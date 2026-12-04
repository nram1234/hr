-- A-38 · HR review of web check-ins: tenant_today alert 'web_unusual' + web days per employee for reports.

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
         where dv.tenant_id = v_t and dv.status = 'pending'
        union all
        -- web check-ins outside the normal pattern (D20): office day + out of zone or weak accuracy (> 100 m)
        select 'web_unusual', ev.employee_id, e.full_name_ar, e.full_name_en, max(ev.server_time), count(*)::int
          from public.attendance_events ev join public.employees e on e.id = ev.employee_id
         where ev.tenant_id = v_t and ev.channel = 'web' and ev.work_date = v_date
           and public.employee_day_mode(ev.employee_id, v_date) = 'office'
           and (ev.result = 'pending_exception' or ev.reject_reason = 'outside_zone' or coalesce(ev.accuracy_m, 0) > 100)
         group by ev.employee_id, e.full_name_ar, e.full_name_en) a),
    'pending', public.pending_approvals())
  into v_res;
  return v_res;
end;
$$;

-- Accepted web check-in days per employee in a period. Security invoker: RLS on attendance_events decides who is counted
-- (HR / executive: tenant · manager: reports · employee: self).
create or replace function public.web_days_by_employee(p_from date, p_to date)
returns table (employee_id uuid, web_days int)
language sql stable
set search_path = ''
as $$
  select ev.employee_id, count(distinct ev.work_date)::int
  from public.attendance_events ev
  where ev.channel = 'web' and ev.result = 'accepted' and ev.work_date between p_from and p_to
  group by ev.employee_id
$$;

revoke execute on function public.web_days_by_employee(date, date) from public, anon;
grant execute on function public.web_days_by_employee(date, date) to authenticated;
