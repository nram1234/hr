-- A-37 · attendance_check(…, p_channel) for web check-in (D20) + server_time() + abuse guard.
-- Generated from the 0016 definitions; mobile behaviour unchanged. Web: tenant switch (web_disabled), no device binding,
-- no mock flag, no offline capture (offline_not_allowed_web), optional web accuracy limit. Both channels: max 10 calls
-- per employee per 5 minutes (22023 too_many_attempts).

drop function public.attendance_check(text, double precision, double precision, double precision, boolean, text, text, public.check_method, timestamptz, timestamptz, text, uuid, text, text, text);
drop function public._attendance_check(uuid, timestamptz, text, double precision, double precision, double precision, boolean, text, text, public.check_method, timestamptz, timestamptz, text, uuid, text, text, text);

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
  p_os_version          text default null,
  p_channel             text default 'mobile'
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
  v_web       boolean := p_channel = 'web';
  v_web_acc   int;
  v_acc_eff   int;
begin
  if p_kind not in ('in', 'out') then
    raise exception 'kind must be in or out' using errcode = '22023';
  end if;
  if p_channel is null or p_channel not in ('mobile', 'web') then
    raise exception 'channel must be mobile or web' using errcode = '22023';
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

  -- abuse guard (both channels): max 10 attempts per employee per 5 minutes
  if (select count(*) from public.attendance_events
       where employee_id = p_employee and created_at > now() - interval '5 minutes') >= 10 then
    raise exception 'too_many_attempts' using errcode = '22023';
  end if;

  -- web channel (D20): company switch, no offline capture
  if v_web and not coalesce((v_tenant.settings ->> 'web_check_in_enabled')::boolean, true) then
    v_reason := 'web_disabled';
  end if;
  if v_reason is null and v_web and p_captured_offline_at is not null then
    v_reason := 'offline_not_allowed_web';
  end if;

  v_point := case when p_lat is not null and p_lng is not null
                  then extensions.st_setsrid(extensions.st_makepoint(p_lng, p_lat), 4326)::extensions.geography end;
  v_accuracy_limit := coalesce((v_tenant.settings -> 'geofence' ->> 'accuracy_limit_m')::int, 50);
  v_window_h := coalesce((v_tenant.settings ->> 'offline_window_hours')::int, 12);
  v_web_acc := case when v_web then (v_tenant.settings ->> 'web_accuracy_limit_m')::int end;

  -- 4. server time only; offline capture accepted within the window and flagged
  v_effective := p_now;
  if v_reason is null and not v_web and p_captured_offline_at is not null then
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

  -- 2. device binding (mobile only — a browser has no bound device)
  if v_reason is null and not v_web then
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
  if v_reason is null and not v_web and coalesce(p_is_mock, false) then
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
    elsif p_accuracy > coalesce(v_web_acc, v_site_acc, v_accuracy_limit) then
      v_reason := 'gps_too_weak';
    elsif not v_inside then
      v_policy := coalesce(v_site_pol, v_tenant.settings -> 'geofence' ->> 'out_of_zone_policy', 'exception');
      if v_policy = 'exception' and nullif(trim(p_exception_reason), '') is not null then
        v_result := 'pending_exception';
      else
        v_reason := 'outside_zone';
      end if;
    end if;
  elsif v_reason is null and p_accuracy > coalesce(v_web_acc, v_accuracy_limit) then
    v_reason := 'gps_too_weak';
  end if;

  v_result := case when v_reason is not null then 'rejected' else coalesce(v_result, 'accepted') end;

  insert into public.attendance_events (tenant_id, employee_id, kind, work_date, server_time, client_time,
      captured_offline_at, uploaded_late, position, accuracy_m, distance_m, site_id, method, device_id, is_mock,
      idempotency_key, result, reject_reason, exception_reason, channel)
  values (v_emp.tenant_id, p_employee, p_kind, v_work_date, p_now, p_client_time,
      case when v_late_up then p_captured_offline_at end, v_late_up,
      case when not v_web and coalesce(p_is_mock, false) then null else v_point end,
      p_accuracy, round(v_distance::numeric, 2), v_site_id, p_method, case when v_web then null else v_device.id end, not v_web and coalesce(p_is_mock, false),
      p_idempotency_key, v_result, v_reason,
      case when v_result = 'pending_exception' then p_exception_reason end, p_channel)
  returning id into v_event;

  if v_result = 'accepted' then
    perform public.recompute_attendance_day(p_employee, v_work_date);
  end if;

  return public.attendance_receipt(v_event);
end;
$$;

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
  p_os_version          text default null,
  p_channel             text default 'mobile'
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
    p_site_id, p_platform, p_device_model, p_os_version, p_channel);
end;
$$;

-- authoritative clock for the web check-in page
create or replace function public.server_time()
returns timestamptz
language sql stable
set search_path = ''
as $$ select now() $$;

revoke execute on function public._attendance_check(uuid, timestamptz, text, double precision, double precision, double precision, boolean, text, text, public.check_method, timestamptz, timestamptz, text, uuid, text, text, text, text) from public, anon, authenticated;
revoke execute on function public.attendance_check(text, double precision, double precision, double precision, boolean, text, text, public.check_method, timestamptz, timestamptz, text, uuid, text, text, text, text) from public, anon;
grant execute on function public.attendance_check(text, double precision, double precision, double precision, boolean, text, text, public.check_method, timestamptz, timestamptz, text, uuid, text, text, text, text) to authenticated;
revoke execute on function public.server_time() from public, anon;
grant execute on function public.server_time() to authenticated;
