-- B-04 · Report RPCs for the Reports page (Reports.dc.html): HR / company admin / executive, caller's tenant.
-- Rows are per employee (or per project / month) so the web can chart by department and export to Excel.
-- Filters: p_month (any day in the month), p_department, p_work_type (null = all).

create or replace function public._report_guard()
returns uuid
language plpgsql stable
security definer
set search_path = ''
as $$
begin
  if not (public.is_hr() or public.has_role('executive')) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  return public.auth_tenant_id();
end;
$$;

-- employees of the caller's tenant matching the filters (terminated people are kept: history reports)
create or replace function public._report_people(p_tenant uuid, p_department uuid, p_work_type public.work_type)
returns table (id uuid, employee_no text, full_name_ar text, full_name_en text, department_id uuid,
               department_ar text, department_en text, work_type public.work_type, status text)
language sql stable
security definer
set search_path = ''
as $$
  select e.id, e.employee_no, e.full_name_ar, e.full_name_en, e.department_id, d.name_ar, d.name_en, e.work_type, e.status
    from public.employees e left join public.departments d on d.id = e.department_id
   where e.tenant_id = p_tenant
     and (p_department is null or e.department_id = p_department)
     and (p_work_type is null or e.work_type = p_work_type)
$$;

-- 1 · monthly attendance: days and hours per employee
create or replace function public.report_monthly_attendance(
  p_month date, p_department uuid default null, p_work_type public.work_type default null)
returns table (employee_id uuid, employee_no text, full_name_ar text, full_name_en text, department_ar text,
               department_en text, work_type public.work_type, scheduled_days int, present_days int, late_days int,
               absent_days int, leave_days int, remote_days int, field_days int, worked_hours numeric,
               overtime_hours numeric)
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_tenant uuid := public._report_guard();
  v_from date := date_trunc('month', p_month)::date;
  v_to date := (date_trunc('month', p_month) + interval '1 month')::date;
begin
  return query
  select p.id, p.employee_no, p.full_name_ar, p.full_name_en, p.department_ar, p.department_en, p.work_type,
         count(d.*) filter (where d.status not in ('weekend', 'holiday', 'pending'))::int,
         count(d.*) filter (where d.status in ('present', 'late', 'remote', 'field', 'half_day'))::int,
         count(d.*) filter (where d.status = 'late')::int,
         count(d.*) filter (where d.status = 'absent')::int,
         count(d.*) filter (where d.status = 'leave')::int,
         count(d.*) filter (where d.status = 'remote')::int,
         count(d.*) filter (where d.status = 'field')::int,
         round(coalesce(sum(d.worked_minutes), 0) / 60.0, 1),
         round(coalesce(sum(d.overtime_minutes), 0) / 60.0, 1)
    from public._report_people(v_tenant, p_department, p_work_type) p
    left join public.attendance_days d on d.employee_id = p.id and d.work_date >= v_from and d.work_date < v_to
   where p.status in ('active', 'invited') or d.id is not null
   group by p.id, p.employee_no, p.full_name_ar, p.full_name_en, p.department_ar, p.department_en, p.work_type
   order by p.department_ar nulls last, p.full_name_ar;
end;
$$;

-- 2 · lateness & absence; late_by_dow = late minutes per weekday (index 0 = Sunday … 6 = Saturday)
create or replace function public.report_lateness_absence(
  p_month date, p_department uuid default null, p_work_type public.work_type default null)
returns table (employee_id uuid, employee_no text, full_name_ar text, full_name_en text, department_id uuid,
               department_ar text, department_en text, work_type public.work_type, late_days int, late_minutes int,
               absent_days int, early_leave_minutes int, late_by_dow int[])
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_tenant uuid := public._report_guard();
  v_from date := date_trunc('month', p_month)::date;
  v_to date := (date_trunc('month', p_month) + interval '1 month')::date;
begin
  return query
  select p.id, p.employee_no, p.full_name_ar, p.full_name_en, p.department_id, p.department_ar, p.department_en,
         p.work_type,
         count(d.*) filter (where d.late_minutes > 0)::int,
         coalesce(sum(d.late_minutes), 0)::int,
         count(d.*) filter (where d.status = 'absent')::int,
         coalesce(sum(d.early_leave_minutes), 0)::int,
         array(select coalesce(sum(x.late_minutes), 0)::int
                 from generate_series(0, 6) g(dow)
                 left join public.attendance_days x on x.employee_id = p.id and x.work_date >= v_from
                       and x.work_date < v_to and extract(dow from x.work_date) = g.dow
                group by g.dow order by g.dow)
    from public._report_people(v_tenant, p_department, p_work_type) p
    left join public.attendance_days d on d.employee_id = p.id and d.work_date >= v_from and d.work_date < v_to
   where p.status in ('active', 'invited') or d.id is not null
   group by p.id, p.employee_no, p.full_name_ar, p.full_name_en, p.department_id, p.department_ar, p.department_en,
            p.work_type
   order by 10 desc, p.full_name_ar;
end;
$$;

-- 3 · overtime (for payroll)
create or replace function public.report_overtime(
  p_month date, p_department uuid default null, p_work_type public.work_type default null)
returns table (employee_id uuid, employee_no text, full_name_ar text, full_name_en text, department_ar text,
               department_en text, work_type public.work_type, overtime_days int, overtime_hours numeric,
               worked_hours numeric)
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_tenant uuid := public._report_guard();
  v_from date := date_trunc('month', p_month)::date;
  v_to date := (date_trunc('month', p_month) + interval '1 month')::date;
begin
  return query
  select p.id, p.employee_no, p.full_name_ar, p.full_name_en, p.department_ar, p.department_en, p.work_type,
         count(d.*) filter (where d.overtime_minutes > 0)::int,
         round(coalesce(sum(d.overtime_minutes), 0) / 60.0, 1),
         round(coalesce(sum(d.worked_minutes), 0) / 60.0, 1)
    from public._report_people(v_tenant, p_department, p_work_type) p
    join public.attendance_days d on d.employee_id = p.id and d.work_date >= v_from and d.work_date < v_to
   group by p.id, p.employee_no, p.full_name_ar, p.full_name_en, p.department_ar, p.department_en, p.work_type
  having sum(d.overtime_minutes) > 0
   order by 9 desc, p.full_name_ar;
end;
$$;

-- 4 · leave balances of the year of p_month, one row per employee × leave type
create or replace function public.report_leave_balances(
  p_month date, p_department uuid default null, p_work_type public.work_type default null)
returns table (employee_id uuid, employee_no text, full_name_ar text, full_name_en text, department_ar text,
               department_en text, leave_type_ar text, leave_type_en text, entitled numeric, carried numeric,
               adjusted numeric, used numeric, pending numeric, available numeric)
language plpgsql stable
security definer
set search_path = ''
as $$
declare v_tenant uuid := public._report_guard();
begin
  return query
  select p.id, p.employee_no, p.full_name_ar, p.full_name_en, p.department_ar, p.department_en, t.name_ar, t.name_en,
         b.entitled, b.carried, b.adjusted, b.used, b.pending, b.available
    from public._report_people(v_tenant, p_department, p_work_type) p
    join public.leave_balances b on b.employee_id = p.id and b.year = extract(year from p_month)::int
    join public.leave_types t on t.id = b.leave_type_id
   where p.status in ('active', 'invited')
   order by p.department_ar nulls last, p.full_name_ar, t.name_ar;
end;
$$;

-- 5 · project hours of the month per project × employee (non-rejected entries), with the project's budget
create or replace function public.report_project_hours(
  p_month date, p_department uuid default null, p_work_type public.work_type default null)
returns table (project_id uuid, project_name text, client_name text, project_status text, hours_budget numeric,
               employee_id uuid, full_name_ar text, full_name_en text, department_ar text, department_en text,
               approved_hours numeric, pending_hours numeric, month_hours numeric, total_logged_hours numeric)
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_tenant uuid := public._report_guard();
  v_from date := date_trunc('month', p_month)::date;
  v_to date := (date_trunc('month', p_month) + interval '1 month')::date;
begin
  return query
  select pr.id, pr.name, pr.client_name, pr.status, pr.hours_budget, p.id, p.full_name_ar, p.full_name_en,
         p.department_ar, p.department_en,
         round(coalesce(sum(t.minutes) filter (where t.status = 'approved'), 0) / 60.0, 1),
         round(coalesce(sum(t.minutes) filter (where t.status in ('draft', 'submitted')), 0) / 60.0, 1),
         round(coalesce(sum(t.minutes), 0) / 60.0, 1),
         (select round(coalesce(sum(a.minutes), 0) / 60.0, 1) from public.timesheet_entries a
           where a.project_id = pr.id and a.status <> 'rejected')
    from public.timesheet_entries t
    join public.projects pr on pr.id = t.project_id
    join public._report_people(v_tenant, p_department, p_work_type) p on p.id = t.employee_id
   where t.tenant_id = v_tenant and t.status <> 'rejected' and t.work_date >= v_from and t.work_date < v_to
   group by pr.id, pr.name, pr.client_name, pr.status, pr.hours_budget, p.id, p.full_name_ar, p.full_name_en,
            p.department_ar, p.department_en
   order by pr.name, 13 desc;
end;
$$;

-- 6 · evaluation results of a cycle (default: the latest cycle with results)
create or replace function public.report_evaluation_distribution(
  p_cycle uuid default null, p_department uuid default null, p_work_type public.work_type default null)
returns table (cycle_id uuid, cycle_name text, cycle_type public.cycle_type, period_start date, employee_id uuid,
               employee_no text, full_name_ar text, full_name_en text, department_ar text, department_en text,
               final_total numeric, band text, breakdown jsonb, published boolean)
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_tenant uuid := public._report_guard();
  v_cycle uuid := p_cycle;
begin
  if v_cycle is null then
    select c.id into v_cycle from public.evaluation_cycles c
     where c.tenant_id = v_tenant and exists (select 1 from public.evaluation_results r where r.cycle_id = c.id)
     order by c.period_start desc limit 1;
  end if;
  return query
  select c.id, c.name, c.type, c.period_start, p.id, p.employee_no, p.full_name_ar, p.full_name_en,
         p.department_ar, p.department_en, r.final_total, r.band, r.breakdown, r.published_at is not null
    from public.evaluation_results r
    join public.evaluation_cycles c on c.id = r.cycle_id and c.tenant_id = v_tenant
    join public._report_people(v_tenant, p_department, p_work_type) p on p.id = r.employee_id
   where r.cycle_id = v_cycle
   order by r.final_total desc, p.full_name_ar;
end;
$$;

-- 7 · turnover for the 12 months ending with p_month. Joiners by hired_at; leavers by the audited change to
-- status 'terminated' (or the last update for terminations older than the audit trail).
create or replace function public.report_turnover(
  p_month date, p_department uuid default null, p_work_type public.work_type default null)
returns table (period_month date, headcount_start int, joined int, left_count int, headcount_end int, turnover_pct numeric)
language plpgsql stable
security definer
set search_path = ''
as $$
declare v_tenant uuid := public._report_guard();
begin
  return query
  with ppl as (
    select p.id, e.hired_at,
           case when e.status = 'terminated' then coalesce(
             (select min(a.at)::date from public.audit_log a
               where a.entity = 'employees' and a.entity_id = e.id and a.after ->> 'status' = 'terminated'
                 and coalesce(a.before ->> 'status', '') <> 'terminated'),
             e.updated_at::date) end left_on
      from public._report_people(v_tenant, p_department, p_work_type) p join public.employees e on e.id = p.id
  ),
  months as (
    select g::date m from generate_series(date_trunc('month', p_month) - interval '11 months',
                                          date_trunc('month', p_month), interval '1 month') g
  ),
  agg as (
    select months.m,
           (select count(*) from ppl where (hired_at is null or hired_at < months.m) and (left_on is null or left_on >= months.m))::int s,
           (select count(*) from ppl where hired_at >= months.m and hired_at < months.m + interval '1 month')::int j,
           (select count(*) from ppl where left_on >= months.m and left_on < months.m + interval '1 month')::int l
      from months
  )
  select agg.m, agg.s, agg.j, agg.l, agg.s + agg.j - agg.l,
         case when (agg.s + agg.s + agg.j - agg.l) > 0
              then round(agg.l * 100.0 / ((agg.s + agg.s + agg.j - agg.l) / 2.0), 1) else 0 end
    from agg order by agg.m;
end;
$$;

revoke execute on function public._report_guard() from public, anon, authenticated;
revoke execute on function public._report_people(uuid, uuid, public.work_type) from public, anon, authenticated;
do $$
declare f text;
begin
  foreach f in array array[
    'public.report_monthly_attendance(date, uuid, public.work_type)',
    'public.report_lateness_absence(date, uuid, public.work_type)',
    'public.report_overtime(date, uuid, public.work_type)',
    'public.report_leave_balances(date, uuid, public.work_type)',
    'public.report_project_hours(date, uuid, public.work_type)',
    'public.report_evaluation_distribution(uuid, uuid, public.work_type)',
    'public.report_turnover(date, uuid, public.work_type)'
  ] loop
    execute format('revoke execute on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated', f);
  end loop;
end;
$$;
