-- A-23 · Aggregates for Overview (Dashboard) and TeamToday (mobile).
-- "today" = the tenant's local date. Day classification per active employee:
--   attendance_days.status if present (present/late/remote/field/leave/holiday/absent/half_day/weekend),
--   otherwise weekend (tenant weekend day) or not_yet (no check-in yet; the absence cron sets 'absent' later).

create or replace function public.tenant_local_date(p_tenant uuid)
returns date
language sql stable
security definer
set search_path = ''
as $$
  select (now() at time zone t.timezone)::date from public.tenants t where t.id = p_tenant
$$;

-- classification of every active employee in scope for a date (internal)
create or replace function public._day_board(p_tenant uuid, p_date date, p_branch uuid default null,
  p_department uuid default null, p_manager uuid default null)
returns table (employee_id uuid, branch_id uuid, department_id uuid, status text, first_in timestamptz,
               late_minutes int, site_id uuid, distance_m numeric)
language sql stable
security definer
set search_path = ''
as $$
  select e.id, e.branch_id, e.department_id,
         case
           when d.status is not null and d.status <> 'pending' then d.status::text
           when extract(dow from p_date)::smallint = any(t.weekend_days) then 'weekend'
           when exists (select 1 from public.holidays h where h.tenant_id = p_tenant and h.date = p_date) then 'holiday'
           else 'not_yet'
         end,
         d.first_in, coalesce(d.late_minutes, 0),
         ev.site_id, ev.distance_m
  from public.employees e
  join public.tenants t on t.id = e.tenant_id
  left join public.attendance_days d on d.employee_id = e.id and d.work_date = p_date
  left join lateral (
    select a.site_id, a.distance_m from public.attendance_events a
     where a.employee_id = e.id and a.work_date = p_date and a.kind = 'in' and a.result = 'accepted'
     order by a.server_time limit 1) ev on true
  where e.tenant_id = p_tenant and e.status = 'active'
    and (p_branch is null or e.branch_id = p_branch)
    and (p_department is null or e.department_id = p_department)
    and (p_manager is null or e.manager_id = p_manager)
$$;

-- pending approvals for the caller: HR → whole tenant; manager → direct reports
create or replace function public.pending_approvals()
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_t  uuid := public.auth_tenant_id();
  v_me uuid := public.auth_employee_id();
  v_hr boolean := public.is_hr();
begin
  if v_t is null then raise exception 'not allowed' using errcode = '42501'; end if;
  return jsonb_build_object(
    'leaves', (select count(*) from public.leave_requests r join public.employees e on e.id = r.employee_id
                where r.tenant_id = v_t and r.employee_id <> v_me
                  and ((v_hr and r.status in ('pending_hr', 'pending_manager')) or (r.status = 'pending_manager' and e.manager_id = v_me))),
    'leaves_waiting_hr', case when v_hr then (select count(*) from public.leave_requests where tenant_id = v_t and status = 'pending_hr') end,
    'regularizations', (select count(*) from public.regularization_requests r join public.employees e on e.id = r.employee_id
                where r.tenant_id = v_t and r.employee_id <> v_me
                  and ((v_hr and r.status in ('pending_hr', 'pending_manager')) or (r.status = 'pending_manager' and e.manager_id = v_me))),
    'exceptions', (select count(*) from public.attendance_events a join public.employees e on e.id = a.employee_id
                where a.tenant_id = v_t and a.result = 'pending_exception' and a.employee_id <> v_me
                  and (v_hr or e.manager_id = v_me)),
    'timesheets', (select count(*) from public.timesheet_entries s join public.employees e on e.id = s.employee_id
                left join public.projects p on p.id = s.project_id
                where s.tenant_id = v_t and s.status = 'submitted' and s.employee_id <> v_me
                  and (v_hr or e.manager_id = v_me or p.manager_id = v_me)),
    'devices', case when v_hr then (select count(*) from public.devices where tenant_id = v_t and status = 'pending') end);
end;
$$;

-- Overview: KPI counts, branch counts, alerts, pending (HR, company admin, executive)
create or replace function public.tenant_today(p_branch uuid default null, p_department uuid default null)
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_t    uuid := public.auth_tenant_id();
  v_date date;
  v_res  jsonb;
begin
  if v_t is null or not (public.is_hr() or public.has_role('executive')) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  v_date := public.tenant_local_date(v_t);

  with b as (select * from public._day_board(v_t, v_date, p_branch, p_department))
  select jsonb_build_object(
    'date', v_date,
    'total', (select count(*) from b),
    'counts', jsonb_build_object(
      'present', (select count(*) from b where status = 'present'),
      'late',    (select count(*) from b where status = 'late'),
      'remote',  (select count(*) from b where status = 'remote'),
      'field',   (select count(*) from b where status = 'field'),
      'leave',   (select count(*) from b where status in ('leave', 'half_day')),
      'absent',  (select count(*) from b where status = 'absent'),
      'not_yet', (select count(*) from b where status = 'not_yet'),
      'holiday', (select count(*) from b where status = 'holiday'),
      'weekend', (select count(*) from b where status = 'weekend')),
    'avg_late_minutes', (select coalesce(round(avg(late_minutes)), 0) from b where status = 'late'),
    'remote_with_plan', (select count(*) from b join public.daily_reports r on r.employee_id = b.employee_id and r.work_date = v_date
                          where b.status = 'remote' and jsonb_array_length(r.plan) > 0),
    'field_visits_open', (select count(*) from public.site_visits v where v.tenant_id = v_t and not v.completed
                           and v.started_at >= (v_date::timestamp at time zone (select timezone from public.tenants where id = v_t))),
    'leave_sick', (select count(*) from b join public.leave_requests r on r.employee_id = b.employee_id
                     and v_date between r.start_date and r.end_date and r.status = 'approved'
                   join public.leave_types lt on lt.id = r.leave_type_id and lt.code = 'sick'
                   where b.status = 'leave'),
    'by_branch', (select coalesce(jsonb_agg(x order by x.on_site desc), '[]') from (
        select br.id as branch_id, br.name_ar, br.name_en,
               count(b.employee_id) filter (where b.status in ('present', 'late')) as on_site,
               count(b.employee_id) as total
        from public.branches br left join b on b.branch_id = br.id
        where br.tenant_id = v_t and br.active and (p_branch is null or br.id = p_branch)
        group by br.id) x),
    'alerts', (select coalesce(jsonb_agg(a order by a.at desc), '[]') from (
        -- mock-location attempts today
        select 'mock_location' as type, ev.employee_id, e.full_name_ar, e.full_name_en, ev.server_time as at, null::int as count
          from public.attendance_events ev join public.employees e on e.id = ev.employee_id
         where ev.tenant_id = v_t and ev.reject_reason = 'mock_location' and ev.work_date = v_date
        union all
        -- 3+ absences in the last 10 calendar-working days
        select 'repeated_absence', d.employee_id, e.full_name_ar, e.full_name_en, max(d.updated_at), count(*)::int
          from public.attendance_days d join public.employees e on e.id = d.employee_id
         where d.tenant_id = v_t and d.status = 'absent' and d.work_date > v_date - 14 and d.work_date <= v_date
         group by d.employee_id, e.full_name_ar, e.full_name_en having count(*) >= 3
        union all
        -- device change requests
        select 'device_change', dv.employee_id, e.full_name_ar, e.full_name_en, dv.requested_at, null
          from public.devices dv join public.employees e on e.id = dv.employee_id
         where dv.tenant_id = v_t and dv.status = 'pending') a),
    'pending', public.pending_approvals())
  into v_res;
  return v_res;
end;
$$;

-- On-time vs late for the last N working days (Overview chart)
create or replace function public.tenant_trend(p_days int default 14, p_branch uuid default null, p_department uuid default null)
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_t    uuid := public.auth_tenant_id();
  v_date date;
begin
  if v_t is null or not (public.is_hr() or public.has_role('executive')) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  v_date := public.tenant_local_date(v_t);
  return (
    with days as (
      select d::date as day
        from generate_series(v_date - 60, v_date, interval '1 day') d, public.tenants t
       where t.id = v_t and not (extract(dow from d)::smallint = any(t.weekend_days))
         and not exists (select 1 from public.holidays h where h.tenant_id = v_t and h.date = d::date)
       order by 1 desc limit least(greatest(coalesce(p_days, 14), 1), 60)
    )
    select coalesce(jsonb_agg(jsonb_build_object(
             'date', days.day,
             'on_time', (select count(*) from public.attendance_days a join public.employees e on e.id = a.employee_id
                          where a.tenant_id = v_t and a.work_date = days.day and a.status in ('present', 'remote', 'field')
                            and (p_branch is null or e.branch_id = p_branch) and (p_department is null or e.department_id = p_department)),
             'late', (select count(*) from public.attendance_days a join public.employees e on e.id = a.employee_id
                       where a.tenant_id = v_t and a.work_date = days.day and a.status = 'late'
                         and (p_branch is null or e.branch_id = p_branch) and (p_department is null or e.department_id = p_department)))
           order by days.day), '[]')
    from days);
end;
$$;

-- TeamToday (manager on mobile): direct reports with today's status
create or replace function public.team_today()
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_t    uuid := public.auth_tenant_id();
  v_me   uuid := public.auth_employee_id();
  v_date date;
begin
  if v_me is null then raise exception 'not allowed' using errcode = '42501'; end if;
  v_date := public.tenant_local_date(v_t);
  return (
    with b as (select * from public._day_board(v_t, v_date, null, null, v_me))
    select jsonb_build_object(
      'date', v_date,
      'counts', (select coalesce(jsonb_object_agg(status, n), '{}') from (select status, count(*) n from b group by status) c),
      'people', (select coalesce(jsonb_agg(jsonb_build_object(
          'employee_id', b.employee_id, 'full_name_ar', e.full_name_ar, 'full_name_en', e.full_name_en,
          'avatar_path', e.avatar_path, 'status', b.status, 'first_in', b.first_in, 'late_minutes', b.late_minutes,
          'site_id', b.site_id, 'site_name_ar', s.name_ar, 'site_name_en', s.name_en, 'distance_m', b.distance_m,
          'leave_until', (select max(r.end_date) from public.leave_requests r where r.employee_id = b.employee_id
                           and r.status = 'approved' and v_date between r.start_date and r.end_date),
          'shift_start', sh.start_time)
          order by array_position(array['not_yet','late','present','field','remote','leave','absent'], b.status), e.full_name_ar), '[]')
        from b join public.employees e on e.id = b.employee_id
        left join public.sites s on s.id = b.site_id
        left join lateral (select (public.employee_shift_on(b.employee_id, v_date)).start_time) sh on true)));
end;
$$;

revoke execute on function public.tenant_local_date(uuid) from public, anon;
revoke execute on function public._day_board(uuid, date, uuid, uuid, uuid) from public, anon, authenticated;
grant execute on function public.tenant_local_date(uuid) to authenticated;
do $$
declare f text;
begin
  foreach f in array array['public.pending_approvals()', 'public.tenant_today(uuid, uuid)',
                           'public.tenant_trend(int, uuid, uuid)', 'public.team_today()'] loop
    execute format('revoke execute on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated', f);
  end loop;
end;
$$;
