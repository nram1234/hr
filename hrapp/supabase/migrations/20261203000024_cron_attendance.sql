-- A-28 (part) · Notifications writer + attendance jobs: auto-close missing check-outs, mark absences.
-- Push delivery (FCM) and check-in/out reminders come with A-25 / the mobile step; this writes in-app notifications.

-- in-app notification for an employee (no-op if the employee has no linked user yet)
create or replace function public.notify_employee(p_employee uuid, p_type text, p_title_ar text, p_title_en text,
  p_body_ar text default null, p_body_en text default null, p_data jsonb default '{}')
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare v_id uuid;
begin
  insert into public.notifications (tenant_id, user_id, type, title_ar, title_en, body_ar, body_en, data)
  select e.tenant_id, e.user_id, p_type, p_title_ar, p_title_en, p_body_ar, p_body_en, coalesce(p_data, '{}')
    from public.employees e where e.id = p_employee and e.user_id is not null
  returning id into v_id;
  return v_id;
end;
$$;
revoke execute on function public.notify_employee(uuid, text, text, text, text, text, jsonb) from public, anon, authenticated;

-- Close days that have a check-in but no check-out once the shift end + 4 h has passed
-- (flexible / no shift: next local midnight + 4 h). Flags them for regularization and notifies the employee.
create or replace function public.close_missing_checkouts(p_now timestamptz default now())
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  r record;
  n int := 0;
  v_end timestamptz;
begin
  for r in
    select d.id, d.employee_id, d.work_date, t.timezone, d.shift_id
      from public.attendance_days d
      join public.employees e on e.id = d.employee_id
      join public.tenants t on t.id = d.tenant_id
     where d.first_in is not null and d.last_out is null and not d.auto_closed
       and d.work_date >= (p_now - interval '3 days')::date
  loop
    select w.end_at into v_end
      from public.shifts s, public.shift_window(s, r.work_date, r.timezone) w where s.id = r.shift_id;
    v_end := coalesce(v_end, ((r.work_date + 1)::timestamp at time zone r.timezone)) + interval '4 hours';
    if p_now >= v_end then
      update public.attendance_days set auto_closed = true, needs_regularization = true where id = r.id;
      perform public.notify_employee(r.employee_id, 'missing_checkout',
        'نسيت تسجّل انصراف', 'You forgot to check out',
        'يوم ' || to_char(r.work_date, 'YYYY-MM-DD') || ' اتقفل تلقائيًا. ابعت طلب تصحيح.',
        'The day ' || to_char(r.work_date, 'YYYY-MM-DD') || ' was closed automatically. Send a correction request.',
        jsonb_build_object('route', '/attendance', 'work_date', r.work_date));
      n := n + 1;
    end if;
  end loop;
  return n;
end;
$$;

-- Mark absent: active employees scheduled to work today (shift work day, not weekend/holiday, no approved leave)
-- with no check-in after shift end + grace. Flexible / no shift: after local end of day.
create or replace function public.mark_absences(p_now timestamptz default now())
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  r record;
  n int := 0;
  v_date date;
  v_shift public.shifts;
  v_deadline timestamptz;
begin
  for r in
    select e.id as employee_id, e.tenant_id, t.timezone, t.weekend_days, coalesce((t.settings ->> 'grace_minutes')::int, 15) as grace
      from public.employees e join public.tenants t on t.id = e.tenant_id
     where e.status = 'active' and t.status in ('trial', 'active', 'past_due')
  loop
    -- yesterday and today in the tenant's local calendar (catches night shifts)
    foreach v_date in array array[((p_now at time zone r.timezone)::date - 1), (p_now at time zone r.timezone)::date] loop
      continue when extract(dow from v_date)::smallint = any(r.weekend_days);
      continue when exists (select 1 from public.holidays h where h.tenant_id = r.tenant_id and h.date = v_date);
      continue when exists (select 1 from public.leave_requests l where l.employee_id = r.employee_id
                              and l.status = 'approved' and v_date between l.start_date and l.end_date);
      continue when exists (select 1 from public.attendance_days d where d.employee_id = r.employee_id and d.work_date = v_date
                              and (d.first_in is not null or d.status <> 'pending'));
      v_shift := public.employee_shift_on(r.employee_id, v_date);
      continue when v_shift.id is not null and not (extract(dow from v_date)::smallint = any(v_shift.work_days));
      if v_shift.id is not null and not v_shift.flexible then
        select w.end_at + make_interval(mins => coalesce(v_shift.grace_minutes, r.grace)) into v_deadline
          from public.shift_window(v_shift, v_date, r.timezone) w;
      else
        v_deadline := (v_date + 1)::timestamp at time zone r.timezone;
      end if;
      if p_now >= v_deadline then
        insert into public.attendance_days (tenant_id, employee_id, work_date, shift_id, status)
        values (r.tenant_id, r.employee_id, v_date, v_shift.id, 'absent')
        on conflict (employee_id, work_date) do update set status = 'absent'
          where public.attendance_days.first_in is null and public.attendance_days.status = 'pending';
        n := n + 1;
      end if;
    end loop;
  end loop;
  return n;
end;
$$;

create or replace function public.run_attendance_jobs()
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
begin
  return jsonb_build_object('closed', public.close_missing_checkouts(now()), 'absent', public.mark_absences(now()));
end;
$$;

revoke execute on function public.close_missing_checkouts(timestamptz) from public, anon, authenticated;
revoke execute on function public.mark_absences(timestamptz) from public, anon, authenticated;
revoke execute on function public.run_attendance_jobs() from public, anon, authenticated;

-- every 15 minutes (each tenant's local time is handled inside)
select cron.schedule('hr-attendance-jobs', '*/15 * * * *', $$select public.run_attendance_jobs()$$);
