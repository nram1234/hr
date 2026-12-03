-- A-21 · Leave working days + preview (LeaveRequest screen).
-- Team = active colleagues in the same department. Balance year = year of start_date.

-- working days in [start, end] for a tenant, excluding weekend (unless the type counts weekends) and holidays
create or replace function public.leave_working_days(p_tenant uuid, p_start date, p_end date,
  p_half_day boolean default false, p_counts_weekends boolean default false)
returns numeric
language sql stable
security definer
set search_path = ''
as $$
  with days as (
    select d::date as day from generate_series(p_start, p_end, interval '1 day') d
  ), t as (select weekend_days from public.tenants where id = p_tenant)
  select case when p_half_day then least(count(*), 1) * 0.5 else count(*)::numeric end
  from days, t
  where (p_counts_weekends or not (extract(dow from days.day)::smallint = any(t.weekend_days)))
    and not exists (select 1 from public.holidays h where h.tenant_id = p_tenant and h.date = days.day)
$$;

-- per-day list of working dates (used for conflicts and to mark attendance days as leave)
create or replace function public.leave_working_dates(p_tenant uuid, p_start date, p_end date, p_counts_weekends boolean default false)
returns setof date
language sql stable
security definer
set search_path = ''
as $$
  select d::date
  from generate_series(p_start, p_end, interval '1 day') d, public.tenants t
  where t.id = p_tenant
    and (p_counts_weekends or not (extract(dow from d)::smallint = any(t.weekend_days)))
    and not exists (select 1 from public.holidays h where h.tenant_id = p_tenant and h.date = d::date)
  order by 1
$$;

-- internal preview for an explicit employee (used by submit + tests)
create or replace function public._leave_request_preview(p_employee uuid, p_type uuid, p_start date, p_end date,
  p_half_day boolean default false, p_exclude_request uuid default null)
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_emp      public.employees;
  v_type     public.leave_types;
  v_dept     public.departments;
  v_days     numeric;
  v_bal      public.leave_balances;
  v_errors   text[] := '{}';
  v_team     int;
  v_min_left int;
  v_conf     jsonb;
  v_path     jsonb;
  v_manager  public.employees;
begin
  select * into v_emp from public.employees where id = p_employee;
  select * into v_type from public.leave_types where id = p_type and tenant_id = v_emp.tenant_id and active;
  if v_type.id is null then raise exception 'unknown leave type' using errcode = '22023'; end if;
  if p_end < p_start then raise exception 'end before start' using errcode = '22023'; end if;
  if p_half_day and p_start <> p_end then raise exception 'half day must be a single date' using errcode = '22023'; end if;

  v_days := public.leave_working_days(v_emp.tenant_id, p_start, p_end, p_half_day, v_type.counts_weekends);
  if v_days = 0 then v_errors := array_append(v_errors, 'no_working_days'); end if;
  if p_half_day and not v_type.allows_half_day then v_errors := array_append(v_errors, 'half_day_not_allowed'); end if;
  if v_type.max_days_per_request is not null and v_days > v_type.max_days_per_request then
    v_errors := array_append(v_errors, 'max_days_exceeded');
  end if;

  if v_type.tracks_balance then
    select * into v_bal from public.leave_balances
     where employee_id = p_employee and leave_type_id = p_type and year = extract(year from p_start)::int;
    if v_bal.id is null then
      v_errors := array_append(v_errors, 'no_balance');
    elsif v_bal.available < v_days then
      v_errors := array_append(v_errors, 'insufficient_balance');
    end if;
  end if;

  if exists (select 1 from public.leave_requests r
              where r.employee_id = p_employee and r.status in ('pending_manager', 'pending_hr', 'approved')
                and (p_exclude_request is null or r.id <> p_exclude_request)
                and daterange(r.start_date, r.end_date, '[]') && daterange(p_start, p_end, '[]')) then
    v_errors := array_append(v_errors, 'overlaps_existing');
  end if;

  -- team conflicts (same department)
  select coalesce(jsonb_agg(jsonb_build_object(
           'employee_id', c.employee_id, 'full_name_ar', c.full_name_ar, 'full_name_en', c.full_name_en,
           'start_date', c.start_date, 'end_date', c.end_date, 'status', c.status) order by c.start_date), '[]')
    into v_conf
    from (select r.employee_id, e.full_name_ar, e.full_name_en, greatest(r.start_date, p_start) start_date,
                 least(r.end_date, p_end) end_date, r.status
            from public.leave_requests r join public.employees e on e.id = r.employee_id
           where r.tenant_id = v_emp.tenant_id and r.employee_id <> p_employee
             and v_emp.department_id is not null and e.department_id = v_emp.department_id
             and r.status in ('pending_manager', 'pending_hr', 'approved')
             and daterange(r.start_date, r.end_date, '[]') && daterange(p_start, p_end, '[]')) c;

  select * into v_dept from public.departments where id = v_emp.department_id;
  if v_dept.id is not null then
    select count(*) into v_team from public.employees
     where department_id = v_dept.id and status = 'active';
    -- fewest colleagues present on any requested working day (requester counted as away)
    select min(v_team - 1 - (
             select count(distinct r.employee_id) from public.leave_requests r join public.employees e on e.id = r.employee_id
              where e.department_id = v_dept.id and r.employee_id <> p_employee
                and r.status in ('pending_manager', 'pending_hr', 'approved')
                and d between r.start_date and r.end_date))
      into v_min_left
      from public.leave_working_dates(v_emp.tenant_id, p_start, p_end, v_type.counts_weekends) d;
  end if;

  select * into v_manager from public.employees where id = v_emp.manager_id;
  v_path := jsonb_build_array(jsonb_build_object('step', 'employee', 'employee_id', v_emp.id));
  if v_manager.id is not null then
    v_path := v_path || jsonb_build_array(jsonb_build_object('step', 'manager', 'employee_id', v_manager.id,
                'full_name_ar', v_manager.full_name_ar, 'full_name_en', v_manager.full_name_en));
  end if;
  if v_type.requires_hr_approval or v_manager.id is null then
    v_path := v_path || jsonb_build_array(jsonb_build_object('step', 'hr'));
  end if;

  return jsonb_build_object(
    'leave_type_id', v_type.id,
    'start_date', p_start,
    'end_date', p_end,
    'half_day', p_half_day,
    'working_days', v_days,
    'tracks_balance', v_type.tracks_balance,
    'balance_before', case when v_bal.id is not null then v_bal.available end,
    'balance_after', case when v_bal.id is not null then v_bal.available - v_days end,
    'requires_attachment', v_type.requires_attachment,
    'conflicts', v_conf,
    'team', case when v_dept.id is null then null else jsonb_build_object(
              'department_id', v_dept.id, 'size', v_team, 'min_present', v_min_left,
              'min_presence', v_dept.min_presence,
              'ok', v_dept.min_presence is null or v_min_left is null or v_min_left >= v_dept.min_presence) end,
    'approval_path', v_path,
    'errors', to_jsonb(v_errors),
    'can_submit', cardinality(v_errors) = 0);
end;
$$;

create or replace function public.leave_request_preview(p_type uuid, p_start date, p_end date, p_half_day boolean default false)
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
begin
  if public.auth_employee_id() is null then raise exception 'not_an_employee' using errcode = '42501'; end if;
  return public._leave_request_preview(public.auth_employee_id(), p_type, p_start, p_end, p_half_day);
end;
$$;

revoke execute on function public.leave_working_days(uuid, date, date, boolean, boolean) from public, anon, authenticated;
revoke execute on function public.leave_working_dates(uuid, date, date, boolean) from public, anon, authenticated;
revoke execute on function public._leave_request_preview(uuid, uuid, date, date, boolean, uuid) from public, anon, authenticated;
revoke execute on function public.leave_request_preview(uuid, date, date, boolean) from public, anon;
grant execute on function public.leave_request_preview(uuid, date, date, boolean) to authenticated;
