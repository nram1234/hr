-- A-18 · Attendance core in SQL: shift resolution, day mode, work date, geofence, day math, attendance_check.
-- All checks run on the server. The Edge Function `attendance-check` (A-19) is a thin wrapper around
-- public.attendance_check(); the internal public._attendance_check() takes the employee and clock explicitly
-- so pgTAP can test it deterministically.

-- ── shift in effect for an employee on a date ────────────────────────────────
create or replace function public.employee_shift_on(p_employee uuid, p_date date)
returns public.shifts
language sql stable
security definer
set search_path = ''
as $$
  select s.*
  from public.shifts s
  where s.id = coalesce(
    (select es.shift_id from public.employee_shifts es
      where es.employee_id = p_employee and p_date between es.effective_from and coalesce(es.effective_to, 'infinity'::date)
      order by es.effective_from desc limit 1),
    (select e.shift_id from public.employees e where e.id = p_employee))
$$;

-- ── office / remote / field for an employee on a date ────────────────────────
create or replace function public.employee_day_mode(p_employee uuid, p_date date)
returns text
language sql stable
security definer
set search_path = ''
as $$
  select case e.work_type
    when 'office' then 'office'
    when 'remote' then 'remote'
    when 'field'  then 'field'
    when 'hybrid' then coalesce(
      e.hybrid_schedule ->> (array['sun','mon','tue','wed','thu','fri','sat'])[extract(dow from p_date)::int + 1],
      'office')
  end
  from public.employees e where e.id = p_employee
$$;

-- ── shift window as timestamptz in the tenant's timezone ─────────────────────
create or replace function public.shift_window(p_shift public.shifts, p_date date, p_tz text,
  out start_at timestamptz, out end_at timestamptz)
language sql stable
set search_path = ''
as $$
  select ((p_date + p_shift.start_time) at time zone p_tz),
         ((p_date + p_shift.end_time + case when p_shift.crosses_midnight then interval '1 day' else interval '0' end) at time zone p_tz)
  where not p_shift.flexible and p_shift.start_time is not null
$$;

-- ── recompute attendance_days from accepted events ───────────────────────────
create or replace function public.recompute_attendance_day(p_employee uuid, p_work_date date)
returns public.attendance_days
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_emp     public.employees;
  v_tz      text;
  v_grace   int;
  v_shift   public.shifts;
  v_first   timestamptz;
  v_last    timestamptz;
  v_start   timestamptz;
  v_end     timestamptz;
  v_mode    text;
  v_late    int := 0;
  v_early   int := 0;
  v_over    int := 0;
  v_worked  int := 0;
  v_break   int := 0;
  v_status  public.day_status;
  v_day     public.attendance_days;
begin
  select * into v_emp from public.employees where id = p_employee;
  select t.timezone, coalesce((t.settings ->> 'grace_minutes')::int, 15) into v_tz, v_grace
    from public.tenants t where t.id = v_emp.tenant_id;
  v_shift := public.employee_shift_on(p_employee, p_work_date);
  v_mode  := public.employee_day_mode(p_employee, p_work_date);

  select min(coalesce(ev.captured_offline_at, ev.server_time)) filter (where ev.kind = 'in'),
         max(coalesce(ev.captured_offline_at, ev.server_time)) filter (where ev.kind = 'out')
    into v_first, v_last
    from public.attendance_events ev
   where ev.employee_id = p_employee and ev.work_date = p_work_date and ev.result = 'accepted';
  if v_last is not null and v_first is not null and v_last < v_first then
    v_last := null;
  end if;

  if v_shift.id is not null then
    v_break := v_shift.break_minutes;
    select w.start_at, w.end_at into v_start, v_end from public.shift_window(v_shift, p_work_date, v_tz) w;
  end if;

  if v_first is not null and v_start is not null
     and v_first > v_start + make_interval(mins => coalesce(v_shift.grace_minutes, v_grace)) then
    v_late := floor(extract(epoch from (v_first - v_start)) / 60);
  end if;

  if v_first is not null and v_last is not null then
    v_worked := floor(extract(epoch from (v_last - v_first)) / 60);
    if v_worked > v_break then v_worked := v_worked - v_break; else v_break := 0; end if;
    if v_end is not null then
      v_early := greatest(0, floor(extract(epoch from (v_end - v_last)) / 60));
      v_over  := greatest(0, floor(extract(epoch from (v_last - v_end)) / 60));
    elsif v_shift.flexible then
      v_over  := greatest(0, v_worked - v_shift.required_minutes);
    end if;
  else
    v_break := 0;
  end if;

  v_status := case
    when v_first is null then 'pending'
    when v_mode = 'remote' then 'remote'
    when v_mode = 'field' then 'field'
    when v_late > 0 then 'late'
    else 'present' end;

  insert into public.attendance_days as d (tenant_id, employee_id, work_date, shift_id, status, first_in, last_out,
      worked_minutes, late_minutes, early_leave_minutes, overtime_minutes, break_minutes, needs_regularization)
  values (v_emp.tenant_id, p_employee, p_work_date, v_shift.id, v_status, v_first, v_last,
      v_worked, v_late, v_early, v_over, v_break, false)
  on conflict (employee_id, work_date) do update set
      shift_id = excluded.shift_id,
      status = case when d.status in ('leave', 'holiday') and excluded.first_in is null then d.status else excluded.status end,
      first_in = excluded.first_in,
      last_out = excluded.last_out,
      worked_minutes = excluded.worked_minutes,
      late_minutes = excluded.late_minutes,
      early_leave_minutes = excluded.early_leave_minutes,
      overtime_minutes = excluded.overtime_minutes,
      break_minutes = excluded.break_minutes,
      needs_regularization = case when excluded.last_out is not null then false else d.needs_regularization end
  returning * into v_day;
  return v_day;
end;
$$;

-- ── receipt JSON (matches the CheckInSuccess screen) ─────────────────────────
create or replace function public.attendance_receipt(p_event uuid)
returns jsonb
language sql stable
security definer
set search_path = ''
as $$
  select jsonb_build_object(
    'event_id', ev.id,
    'kind', ev.kind,
    'result', ev.result,
    'reject_reason', ev.reject_reason,
    'server_time', ev.server_time,
    'effective_time', coalesce(ev.captured_offline_at, ev.server_time),
    'work_date', ev.work_date,
    'uploaded_late', ev.uploaded_late,
    'method', ev.method,
    'distance_m', ev.distance_m,
    'accuracy_m', ev.accuracy_m,
    'site', case when s.id is null then null else jsonb_build_object(
              'id', s.id, 'name_ar', s.name_ar, 'name_en', s.name_en, 'radius_m', s.radius_m) end,
    'day', case when d.id is null then null else jsonb_build_object(
              'status', d.status, 'first_in', d.first_in, 'last_out', d.last_out,
              'late_minutes', d.late_minutes, 'worked_minutes', d.worked_minutes,
              'early_leave_minutes', d.early_leave_minutes, 'overtime_minutes', d.overtime_minutes) end)
  from public.attendance_events ev
  left join public.sites s on s.id = ev.site_id
  left join public.attendance_days d on d.employee_id = ev.employee_id and d.work_date = ev.work_date
  where ev.id = p_event
$$;

-- ── internal: the full check (explicit employee + clock) ─────────────────────
create or replace function public._attendance_check(
  p_employee            uuid,
  p_now                 timestamptz,
  p_kind                text,
  p_lat                 double precision,
  p_lng                 double precision,
  p_accuracy            double precision,
  p_is_mock             boolean,
  p_device_hash         text,
  p_idempotency_key     text,
  p_method              public.check_method default 'gps',
  p_client_time         timestamptz default null,
  p_captured_offline_at timestamptz default null,
  p_exception_reason    text default null,
  p_site_id             uuid default null,
  p_platform            text default null,
  p_device_model        text default null,
  p_os_version          text default null
) returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_emp       public.employees;
  v_tenant    public.tenants;
  v_existing  uuid;
  v_device    public.devices;
  v_point     extensions.geography;
  v_accuracy_limit int;
  v_window_h  int;
  v_effective timestamptz;
  v_late_up   boolean := false;
  v_local     timestamp;
  v_work_date date;
  v_shift     public.shifts;
  v_mode      text;
  v_site_id   uuid;
  v_radius    int;
  v_site_pol  text;
  v_site_acc  int;
  v_distance  double precision;
  v_inside    boolean;
  v_policy    text;
  v_result    public.event_result;
  v_reason    text;
  v_event     uuid;
  v_open_date date;
begin
  if p_kind not in ('in', 'out') then
    raise exception 'kind must be in or out' using errcode = '22023';
  end if;
  if p_idempotency_key is null or length(p_idempotency_key) < 8 then
    raise exception 'idempotency_key required' using errcode = '22023';
  end if;

  select * into v_emp from public.employees where id = p_employee and status in ('invited', 'active');
  if not found then
    raise exception 'not_an_employee' using errcode = '42501';
  end if;
  select * into v_tenant from public.tenants where id = v_emp.tenant_id;

  -- 8. idempotent: same key → same receipt
  select id into v_existing from public.attendance_events
   where employee_id = p_employee and idempotency_key = p_idempotency_key;
  if v_existing is not null then
    return public.attendance_receipt(v_existing);
  end if;

  v_point := case when p_lat is not null and p_lng is not null
                  then extensions.st_setsrid(extensions.st_makepoint(p_lng, p_lat), 4326)::extensions.geography end;
  v_accuracy_limit := coalesce((v_tenant.settings -> 'geofence' ->> 'accuracy_limit_m')::int, 50);
  v_window_h := coalesce((v_tenant.settings ->> 'offline_window_hours')::int, 12);

  -- 4. server time only; offline capture accepted within the window and flagged
  v_effective := p_now;
  if p_captured_offline_at is not null then
    if p_captured_offline_at > p_now + interval '2 minutes' then
      v_reason := 'invalid_offline_time';
    elsif p_now - p_captured_offline_at > make_interval(hours => v_window_h) then
      v_reason := 'offline_too_old';
    else
      v_effective := p_captured_offline_at;
      v_late_up := true;
    end if;
  end if;

  -- work date (night shifts: early-morning check-in belongs to yesterday; check-out closes the open day)
  v_local := v_effective at time zone v_tenant.timezone;
  v_work_date := v_local::date;
  v_shift := public.employee_shift_on(p_employee, v_work_date - 1);
  if v_shift.crosses_midnight and v_local::time < v_shift.end_time then
    v_work_date := v_work_date - 1;
  end if;
  if p_kind = 'out' then
    select d.work_date into v_open_date
      from public.attendance_days d
     where d.employee_id = p_employee and d.first_in is not null and d.last_out is null
       and d.first_in > v_effective - interval '20 hours' and d.first_in <= v_effective
     order by d.first_in desc limit 1;
    v_work_date := coalesce(v_open_date, v_work_date);
  end if;
  v_mode := public.employee_day_mode(p_employee, v_work_date);

  -- 2. device binding
  if v_reason is null then
    select * into v_device from public.devices
     where employee_id = p_employee and status = 'active' and device_hash = p_device_hash;
    if not found then
      v_reason := 'device_not_bound';
      if p_device_hash is not null and length(p_device_hash) >= 16 and p_platform in ('ios', 'android')
         and not exists (select 1 from public.devices where employee_id = p_employee and device_hash = p_device_hash and status = 'pending') then
        insert into public.devices (tenant_id, employee_id, device_hash, platform, model, os_version, status)
        values (v_emp.tenant_id, p_employee, p_device_hash, p_platform, p_device_model, p_os_version, 'pending');
      end if;
    end if;
  end if;

  -- 3. mock location / weak GPS
  if v_reason is null and coalesce(p_is_mock, false) then
    v_reason := 'mock_location';
  end if;
  if v_reason is null and (v_point is null or p_accuracy is null) then
    v_reason := 'location_required';
  end if;

  -- sequence sanity
  if v_reason is null and p_kind = 'in' and exists (
       select 1 from public.attendance_days d
        where d.employee_id = p_employee and d.work_date = v_work_date and d.first_in is not null and d.last_out is null) then
    v_reason := 'already_checked_in';
  end if;
  if v_reason is null and p_kind = 'out' and v_open_date is null then
    v_reason := 'no_check_in';
  end if;

  -- 5. geofence on the server
  if v_reason is null and v_mode <> 'remote' then
    select s.id, s.radius_m, s.out_of_zone_policy, s.accuracy_limit_m,
           extensions.st_distance(s.location, v_point),
           extensions.st_dwithin(s.location, v_point, s.radius_m)
      into v_site_id, v_radius, v_site_pol, v_site_acc, v_distance, v_inside
      from public.sites s
     where s.tenant_id = v_emp.tenant_id and s.active
       and p_method = any(s.allowed_methods)
       and (p_site_id is null or s.id = p_site_id)
       and (
         (v_mode = 'office' and s.kind = 'branch' and (v_emp.branch_id is null or s.branch_id = v_emp.branch_id))
         or exists (select 1 from public.employee_sites es where es.employee_id = p_employee and es.site_id = s.id)
       )
     order by extensions.st_distance(s.location, v_point)
     limit 1;

    if v_site_id is null then
      v_reason := 'no_site_assigned';
    elsif p_accuracy > coalesce(v_site_acc, v_accuracy_limit) then
      v_reason := 'gps_too_weak';
    elsif not v_inside then
      v_policy := coalesce(v_site_pol, v_tenant.settings -> 'geofence' ->> 'out_of_zone_policy', 'exception');
      if v_policy = 'exception' and nullif(trim(p_exception_reason), '') is not null then
        v_result := 'pending_exception';
      else
        v_reason := 'outside_zone';
      end if;
    end if;
  elsif v_reason is null and p_accuracy > v_accuracy_limit then
    v_reason := 'gps_too_weak';
  end if;

  v_result := case when v_reason is not null then 'rejected' else coalesce(v_result, 'accepted') end;

  insert into public.attendance_events (tenant_id, employee_id, kind, work_date, server_time, client_time,
      captured_offline_at, uploaded_late, position, accuracy_m, distance_m, site_id, method, device_id, is_mock,
      idempotency_key, result, reject_reason, exception_reason)
  values (v_emp.tenant_id, p_employee, p_kind, v_work_date, p_now, p_client_time,
      case when v_late_up then p_captured_offline_at end, v_late_up,
      case when coalesce(p_is_mock, false) then null else v_point end,
      p_accuracy, round(v_distance::numeric, 2), v_site_id, p_method, v_device.id, coalesce(p_is_mock, false),
      p_idempotency_key, v_result, v_reason,
      case when v_result = 'pending_exception' then p_exception_reason end)
  returning id into v_event;

  if v_result = 'accepted' then
    perform public.recompute_attendance_day(p_employee, v_work_date);
  end if;

  return public.attendance_receipt(v_event);
end;
$$;

-- ── public entry point (mobile via the attendance-check Edge Function, or directly) ──
create or replace function public.attendance_check(
  p_kind                text,
  p_lat                 double precision,
  p_lng                 double precision,
  p_accuracy            double precision,
  p_is_mock             boolean,
  p_device_hash         text,
  p_idempotency_key     text,
  p_method              public.check_method default 'gps',
  p_client_time         timestamptz default null,
  p_captured_offline_at timestamptz default null,
  p_exception_reason    text default null,
  p_site_id             uuid default null,
  p_platform            text default null,
  p_device_model        text default null,
  p_os_version          text default null
) returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
begin
  if public.auth_employee_id() is null then
    raise exception 'not_an_employee' using errcode = '42501';
  end if;
  return public._attendance_check(public.auth_employee_id(), now(), p_kind, p_lat, p_lng, p_accuracy, p_is_mock,
    p_device_hash, p_idempotency_key, p_method, p_client_time, p_captured_offline_at, p_exception_reason,
    p_site_id, p_platform, p_device_model, p_os_version);
end;
$$;

revoke execute on function public.employee_shift_on(uuid, date) from public, anon;
revoke execute on function public.employee_day_mode(uuid, date) from public, anon;
revoke execute on function public.recompute_attendance_day(uuid, date) from public, anon, authenticated;
revoke execute on function public.attendance_receipt(uuid) from public, anon, authenticated;
revoke execute on function public._attendance_check(uuid, timestamptz, text, double precision, double precision,
  double precision, boolean, text, text, public.check_method, timestamptz, timestamptz, text, uuid, text, text, text)
  from public, anon, authenticated;
revoke execute on function public.attendance_check(text, double precision, double precision, double precision, boolean,
  text, text, public.check_method, timestamptz, timestamptz, text, uuid, text, text, text) from public, anon;
grant execute on function public.employee_shift_on(uuid, date) to authenticated;
grant execute on function public.employee_day_mode(uuid, date) to authenticated;
grant execute on function public.attendance_check(text, double precision, double precision, double precision, boolean,
  text, text, public.check_method, timestamptz, timestamptz, text, uuid, text, text, text) to authenticated;
