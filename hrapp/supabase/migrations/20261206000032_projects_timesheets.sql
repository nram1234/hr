-- B-01 · Projects & timesheets: project summary with budget health, timesheet review, weekly submit,
-- utilization by department. Visibility follows Step 7 decision S7-1 (TASKS.md).

-- Who may see a project's aggregate hours: HR / company admin / executive (all), the project manager,
-- or an active member of the project.
create or replace function public._can_see_project(p_project uuid)
returns boolean
language sql stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.projects p
     where p.id = p_project and p.tenant_id = public.auth_tenant_id()
       and (public.is_hr() or public.has_role('executive') or p.manager_id = public.auth_employee_id()
            or exists (select 1 from public.project_members m
                        where m.project_id = p.id and m.employee_id = public.auth_employee_id()
                          and (m.left_on is null or m.left_on >= current_date)))
  )
$$;

-- Projects with hours against budget. p_month (any day in it) adds that month's hours.
-- health: over = logged > budget or past the end date while still active/planned;
--         risk = logged >= 85% of budget or the end date is within 7 days; otherwise ok.
create or replace function public.project_summary(p_month date default null)
returns table (
  id uuid, name text, client_name text, status text, start_date date, end_date date, hours_budget numeric,
  manager_id uuid, manager_name_ar text, manager_name_en text,
  members int, logged_hours numeric, approved_hours numeric, submitted_hours numeric, month_hours numeric,
  health text
)
language sql stable
security definer
set search_path = ''
as $$
  with t as (select public.auth_tenant_id() tid, public.tenant_local_date(public.auth_tenant_id()) today),
  hours as (
    select e.project_id,
           sum(e.minutes) filter (where e.status <> 'rejected') / 60.0 h_logged,
           sum(e.minutes) filter (where e.status = 'approved') / 60.0 h_approved,
           sum(e.minutes) filter (where e.status = 'submitted') / 60.0 h_submitted,
           sum(e.minutes) filter (where e.status <> 'rejected' and p_month is not null
                                    and e.work_date >= date_trunc('month', p_month)::date
                                    and e.work_date < (date_trunc('month', p_month) + interval '1 month')::date) / 60.0 h_month
      from public.timesheet_entries e, t
     where e.tenant_id = t.tid
     group by e.project_id
  )
  select p.id, p.name, p.client_name, p.status, p.start_date, p.end_date, p.hours_budget,
         p.manager_id, m.full_name_ar, m.full_name_en,
         (select count(*)::int from public.project_members pm
           where pm.project_id = p.id and (pm.left_on is null or pm.left_on >= t.today)),
         round(coalesce(h.h_logged, 0), 1), round(coalesce(h.h_approved, 0), 1), round(coalesce(h.h_submitted, 0), 1),
         round(coalesce(h.h_month, 0), 1),
         case
           when p.status in ('completed', 'cancelled') then 'ok'
           when (p.hours_budget > 0 and coalesce(h.h_logged, 0) > p.hours_budget)
             or (p.end_date is not null and p.end_date < t.today) then 'over'
           when (p.hours_budget > 0 and coalesce(h.h_logged, 0) >= 0.85 * p.hours_budget)
             or (p.end_date is not null and p.end_date <= t.today + 7) then 'risk'
           else 'ok'
         end
    from public.projects p
    cross join t
    left join hours h on h.project_id = p.id
    left join public.employees m on m.id = p.manager_id
   where p.tenant_id = t.tid and public._can_see_project(p.id)
   order by case p.status when 'active' then 0 when 'planned' then 1 when 'on_hold' then 2 else 3 end, p.name
$$;

-- Approve / reject submitted entries. Allowed per entry: HR, the project's manager, or the employee's
-- direct manager — never your own entries. Returns {decided:[ids], skipped:[ids]}.
create or replace function public.decide_timesheets(p_entries uuid[], p_approve boolean, p_note text default null)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_me uuid := public.auth_employee_id();
  v_e public.timesheet_entries;
  v_done uuid[] := '{}';
  v_skip uuid[] := '{}';
  v_id uuid;
begin
  if v_me is null then raise exception 'not allowed' using errcode = '42501'; end if;
  if not p_approve and coalesce(btrim(p_note), '') = '' then
    raise exception 'note_required' using errcode = '22023';
  end if;
  foreach v_id in array coalesce(p_entries, '{}') loop
    select * into v_e from public.timesheet_entries
     where id = v_id and tenant_id = public.auth_tenant_id() for update;
    if found and v_e.status = 'submitted' and v_e.employee_id <> v_me
       and (public.is_hr() or public.is_project_manager_of(v_e.project_id) or public.is_manager_of(v_e.employee_id)) then
      update public.timesheet_entries
         set status = case when p_approve then 'approved' else 'rejected' end,
             reviewer_id = v_me, reviewed_at = now(), review_note = nullif(btrim(p_note), '')
       where id = v_id;
      v_done := array_append(v_done, v_id);
    else
      v_skip := array_append(v_skip, v_id);
    end if;
  end loop;
  return jsonb_build_object('decided', to_jsonb(v_done), 'skipped', to_jsonb(v_skip));
end;
$$;

-- Submit the caller's draft / rejected entries of the week starting p_week_start (7 days). Returns the count.
create or replace function public.submit_timesheet_week(p_week_start date)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare v_n int;
begin
  if public.auth_employee_id() is null then raise exception 'not allowed' using errcode = '42501'; end if;
  update public.timesheet_entries
     set status = 'submitted', reviewer_id = null, reviewed_at = null, review_note = null
   where employee_id = public.auth_employee_id() and tenant_id = public.auth_tenant_id()
     and status in ('draft', 'rejected') and minutes > 0
     and work_date >= p_week_start and work_date < p_week_start + 7;
  get diagnostics v_n = row_count;
  return v_n;
end;
$$;

-- Attendance hours vs project hours per department for the month of p_month (HR / executive).
create or replace function public.utilization_by_department(p_month date)
returns table (department_id uuid, name_ar text, name_en text, employees int,
               attendance_hours numeric, project_hours numeric, utilization_pct int)
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_from date := date_trunc('month', p_month)::date;
  v_to   date := (date_trunc('month', p_month) + interval '1 month')::date;
begin
  if not (public.is_hr() or public.has_role('executive')) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  return query
  with emp as (
    select e.id, e.department_id from public.employees e
     where e.tenant_id = public.auth_tenant_id() and e.status = 'active' and e.department_id is not null
  ),
  att as (
    select emp.department_id, sum(d.worked_minutes) / 60.0 h
      from public.attendance_days d join emp on emp.id = d.employee_id
     where d.work_date >= v_from and d.work_date < v_to
     group by emp.department_id
  ),
  prj as (
    select emp.department_id, sum(t.minutes) / 60.0 h
      from public.timesheet_entries t join emp on emp.id = t.employee_id
     where t.status <> 'rejected' and t.work_date >= v_from and t.work_date < v_to
     group by emp.department_id
  )
  select dp.id, dp.name_ar, dp.name_en,
         (select count(*)::int from emp where emp.department_id = dp.id),
         round(coalesce(att.h, 0), 1), round(coalesce(prj.h, 0), 1),
         case when coalesce(att.h, 0) > 0 then least(100, round(coalesce(prj.h, 0) * 100 / att.h))::int else 0 end
    from public.departments dp
    left join att on att.department_id = dp.id
    left join prj on prj.department_id = dp.id
   where dp.tenant_id = public.auth_tenant_id() and dp.active
     and exists (select 1 from emp where emp.department_id = dp.id)
   order by 7 desc, dp.name_ar;
end;
$$;

revoke execute on function public._can_see_project(uuid) from public, anon, authenticated;
do $$
declare f text;
begin
  foreach f in array array[
    'public.project_summary(date)',
    'public.decide_timesheets(uuid[], boolean, text)',
    'public.submit_timesheet_week(date)',
    'public.utilization_by_department(date)'
  ] loop
    execute format('revoke execute on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated', f);
  end loop;
end;
$$;
