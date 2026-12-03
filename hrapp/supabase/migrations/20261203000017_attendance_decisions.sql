-- A-20 · Attendance decisions + device binding RPCs.
-- Convention: for method = 'manual' events (approved regularizations) server_time holds the corrected time
-- and created_at holds when the correction was recorded.

-- ── device binding (login) ───────────────────────────────────────────────────
-- returns {status: 'active' | 'pending_approval', device_id}
create or replace function public.bind_device(p_device_hash text, p_platform text, p_model text default null,
  p_os_version text default null, p_app_version text default null)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_emp    uuid := public.auth_employee_id();
  v_tenant uuid := public.auth_tenant_id();
  v_dev    public.devices;
begin
  if v_emp is null then raise exception 'not_an_employee' using errcode = '42501'; end if;
  if p_device_hash is null or length(p_device_hash) < 16 or p_platform not in ('ios', 'android') then
    raise exception 'invalid device' using errcode = '22023';
  end if;

  select * into v_dev from public.devices where employee_id = v_emp and status = 'active';
  if found and v_dev.device_hash = p_device_hash then
    update public.devices set model = coalesce(p_model, model), os_version = coalesce(p_os_version, os_version),
           app_version = coalesce(p_app_version, app_version) where id = v_dev.id;
    return jsonb_build_object('status', 'active', 'device_id', v_dev.id);
  elsif not found then
    insert into public.devices (tenant_id, employee_id, device_hash, platform, model, os_version, app_version, status, approved_at)
    values (v_tenant, v_emp, p_device_hash, p_platform, p_model, p_os_version, p_app_version, 'active', now())
    returning * into v_dev;
    return jsonb_build_object('status', 'active', 'device_id', v_dev.id);
  end if;

  select * into v_dev from public.devices where employee_id = v_emp and device_hash = p_device_hash and status = 'pending';
  if not found then
    insert into public.devices (tenant_id, employee_id, device_hash, platform, model, os_version, app_version, status)
    values (v_tenant, v_emp, p_device_hash, p_platform, p_model, p_os_version, p_app_version, 'pending')
    returning * into v_dev;
  end if;
  return jsonb_build_object('status', 'pending_approval', 'device_id', v_dev.id);
end;
$$;

-- HR approves (activates, revoking the old one) or rejects a pending device
create or replace function public.approve_device_change(p_device uuid, p_approve boolean, p_note text default null)
returns public.devices
language plpgsql
security definer
set search_path = ''
as $$
declare v_dev public.devices;
begin
  select * into v_dev from public.devices where id = p_device and tenant_id = public.auth_tenant_id() for update;
  if not found or not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  if v_dev.status <> 'pending' then raise exception 'device is not pending' using errcode = '22023'; end if;

  if p_approve then
    update public.devices set status = 'revoked', revoked_by = public.auth_employee_id(), revoked_at = now()
     where employee_id = v_dev.employee_id and status = 'active';
    update public.devices set status = 'active', approved_by = public.auth_employee_id(), approved_at = now()
     where id = p_device returning * into v_dev;
  else
    update public.devices set status = 'revoked', revoked_by = public.auth_employee_id(), revoked_at = now()
     where id = p_device returning * into v_dev;
  end if;
  return v_dev;
end;
$$;

-- HR resets the binding: revokes the active device; the next login binds the new phone directly
create or replace function public.reset_device_binding(p_employee uuid)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare n int;
begin
  if not public.is_hr() or not exists (select 1 from public.employees where id = p_employee and tenant_id = public.auth_tenant_id()) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  update public.devices set status = 'revoked', revoked_by = public.auth_employee_id(), revoked_at = now()
   where employee_id = p_employee and status in ('active', 'pending');
  get diagnostics n = row_count;
  return n;
end;
$$;

-- ── out-of-zone exception decision (manager of the employee, or HR) ──────────
create or replace function public.decide_attendance_exception(p_event uuid, p_approve boolean, p_note text default null)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare v_ev public.attendance_events;
begin
  select * into v_ev from public.attendance_events
   where id = p_event and tenant_id = public.auth_tenant_id() for update;
  if not found or not (public.is_hr() or public.is_manager_of(v_ev.employee_id)) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  if v_ev.result <> 'pending_exception' then raise exception 'event is not pending' using errcode = '22023'; end if;

  update public.attendance_events set
      result = case when p_approve then 'accepted'::public.event_result else 'rejected'::public.event_result end,
      reject_reason = case when p_approve then null else 'exception_rejected' end,
      decided_by = public.auth_employee_id(), decided_at = now(), decision_note = p_note
   where id = p_event;

  if p_approve then
    perform public.recompute_attendance_day(v_ev.employee_id, v_ev.work_date);
  end if;
  return public.attendance_receipt(p_event);
end;
$$;

-- ── regularization ───────────────────────────────────────────────────────────
create or replace function public.submit_regularization(p_work_date date, p_requested_in timestamptz,
  p_requested_out timestamptz, p_reason text)
returns public.regularization_requests
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_emp public.employees;
  v_req public.regularization_requests;
begin
  select * into v_emp from public.employees where id = public.auth_employee_id();
  if not found then raise exception 'not_an_employee' using errcode = '42501'; end if;
  if p_work_date > (now() at time zone (select timezone from public.tenants where id = v_emp.tenant_id))::date then
    raise exception 'cannot regularize a future day' using errcode = '22023';
  end if;
  insert into public.regularization_requests (tenant_id, employee_id, work_date, requested_in, requested_out, reason, status)
  values (v_emp.tenant_id, v_emp.id, p_work_date, p_requested_in, p_requested_out, p_reason,
          case when v_emp.manager_id is null then 'pending_hr'::public.request_status else 'pending_manager'::public.request_status end)
  returning * into v_req;
  return v_req;
end;
$$;

create or replace function public.decide_regularization(p_request uuid, p_approve boolean, p_note text default null)
returns public.regularization_requests
language plpgsql
security definer
set search_path = ''
as $$
declare v_req public.regularization_requests;
begin
  select * into v_req from public.regularization_requests
   where id = p_request and tenant_id = public.auth_tenant_id() for update;
  if not found or not (public.is_hr() or public.is_manager_of(v_req.employee_id)) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  if v_req.status not in ('pending_manager', 'pending_hr') then
    raise exception 'request is not pending' using errcode = '22023';
  end if;
  if v_req.status = 'pending_hr' and not public.is_hr() then
    raise exception 'waiting for HR' using errcode = '42501';
  end if;

  update public.regularization_requests set
      status = case when p_approve then 'approved'::public.request_status else 'rejected'::public.request_status end,
      approver_id = public.auth_employee_id(), decided_at = now(), note = p_note
   where id = p_request returning * into v_req;

  if p_approve then
    if v_req.requested_in is not null then
      insert into public.attendance_events (tenant_id, employee_id, kind, work_date, server_time, method, idempotency_key, result, decided_by, decided_at)
      values (v_req.tenant_id, v_req.employee_id, 'in', v_req.work_date, v_req.requested_in, 'manual',
              'reg-' || v_req.id || '-in', 'accepted', public.auth_employee_id(), now())
      on conflict (employee_id, idempotency_key) do nothing;
    end if;
    if v_req.requested_out is not null then
      insert into public.attendance_events (tenant_id, employee_id, kind, work_date, server_time, method, idempotency_key, result, decided_by, decided_at)
      values (v_req.tenant_id, v_req.employee_id, 'out', v_req.work_date, v_req.requested_out, 'manual',
              'reg-' || v_req.id || '-out', 'accepted', public.auth_employee_id(), now())
      on conflict (employee_id, idempotency_key) do nothing;
    end if;
    perform public.recompute_attendance_day(v_req.employee_id, v_req.work_date);
  end if;
  return v_req;
end;
$$;

do $$
declare f text;
begin
  foreach f in array array[
    'public.bind_device(text, text, text, text, text)',
    'public.approve_device_change(uuid, boolean, text)',
    'public.reset_device_binding(uuid)',
    'public.decide_attendance_exception(uuid, boolean, text)',
    'public.submit_regularization(date, timestamptz, timestamptz, text)',
    'public.decide_regularization(uuid, boolean, text)'
  ] loop
    execute format('revoke execute on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated', f);
  end loop;
end;
$$;
