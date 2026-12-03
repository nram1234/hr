-- A-22 · Leave flow: submit → manager → (HR if the type requires it) → approved; cancel while pending.
-- Balances move atomically: submit adds to pending; approve moves pending → used; reject/cancel releases pending.
-- On approval the employee's working days are marked status = 'leave' in attendance_days (unless already checked in).

create or replace function public._leave_balance_move(p_req public.leave_requests, p_pending numeric, p_used numeric)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if not (select tracks_balance from public.leave_types where id = p_req.leave_type_id) then
    return;
  end if;
  update public.leave_balances
     set pending = pending + p_pending, used = used + p_used
   where employee_id = p_req.employee_id and leave_type_id = p_req.leave_type_id
     and year = extract(year from p_req.start_date)::int;
  if not found then
    raise exception 'no_balance' using errcode = '22023';
  end if;
end;
$$;

create or replace function public._leave_mark_days(p_req public.leave_requests)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare v_counts boolean;
begin
  select counts_weekends into v_counts from public.leave_types where id = p_req.leave_type_id;
  insert into public.attendance_days (tenant_id, employee_id, work_date, status, note)
  select p_req.tenant_id, p_req.employee_id, d, 'leave', 'leave_request:' || p_req.id
  from public.leave_working_dates(p_req.tenant_id, p_req.start_date, p_req.end_date, v_counts) d
  on conflict (employee_id, work_date) do update
    set status = 'leave', note = excluded.note
    where public.attendance_days.first_in is null;
end;
$$;

create or replace function public.submit_leave_request(p_type uuid, p_start date, p_end date,
  p_half_day boolean default false, p_half_day_part text default null, p_reason text default null,
  p_attachment_path text default null)
returns public.leave_requests
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_emp     public.employees;
  v_type    public.leave_types;
  v_preview jsonb;
  v_req     public.leave_requests;
begin
  select * into v_emp from public.employees where id = public.auth_employee_id();
  if not found then raise exception 'not_an_employee' using errcode = '42501'; end if;

  v_preview := public._leave_request_preview(v_emp.id, p_type, p_start, p_end, p_half_day);
  if not (v_preview ->> 'can_submit')::boolean then
    raise exception '%', (v_preview -> 'errors' ->> 0) using errcode = '22023',
      detail = (v_preview -> 'errors')::text;
  end if;
  select * into v_type from public.leave_types where id = p_type;
  if v_type.requires_attachment and nullif(trim(p_attachment_path), '') is null then
    raise exception 'attachment_required' using errcode = '22023';
  end if;

  insert into public.leave_requests (tenant_id, employee_id, leave_type_id, start_date, end_date, half_day, half_day_part,
      working_days, reason, attachment_path, status, manager_id)
  values (v_emp.tenant_id, v_emp.id, p_type, p_start, p_end, p_half_day, case when p_half_day then p_half_day_part end,
      (v_preview ->> 'working_days')::numeric, p_reason, p_attachment_path,
      case when v_emp.manager_id is null then 'pending_hr'::public.request_status else 'pending_manager'::public.request_status end,
      v_emp.manager_id)
  returning * into v_req;

  perform public._leave_balance_move(v_req, v_req.working_days, 0);
  return v_req;
end;
$$;

-- manager (pending_manager) or HR (any pending) decides
create or replace function public.decide_leave_request(p_request uuid, p_approve boolean, p_note text default null)
returns public.leave_requests
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_req  public.leave_requests;
  v_type public.leave_types;
  v_hr   boolean := public.is_hr();
  v_me   uuid := public.auth_employee_id();
begin
  select * into v_req from public.leave_requests where id = p_request and tenant_id = public.auth_tenant_id() for update;
  if not found or not (v_hr or public.is_manager_of(v_req.employee_id)) or v_req.employee_id = v_me then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  if v_req.status not in ('pending_manager', 'pending_hr') then
    raise exception 'request is not pending' using errcode = '22023';
  end if;
  if v_req.status = 'pending_hr' and not v_hr then
    raise exception 'waiting for HR' using errcode = '42501';
  end if;
  select * into v_type from public.leave_types where id = v_req.leave_type_id;

  if not p_approve then
    update public.leave_requests set status = 'rejected', decision_note = p_note,
        manager_decided_at = case when v_req.status = 'pending_manager' and not v_hr then now() else manager_decided_at end,
        hr_id = case when v_hr then v_me else hr_id end,
        hr_decided_at = case when v_hr then now() else hr_decided_at end
     where id = p_request returning * into v_req;
    perform public._leave_balance_move(v_req, -v_req.working_days, 0);
    return v_req;
  end if;

  if v_req.status = 'pending_manager' and not v_hr and v_type.requires_hr_approval then
    -- manager approved; HR still has to approve
    update public.leave_requests set status = 'pending_hr', manager_id = v_me, manager_decided_at = now(), decision_note = p_note
     where id = p_request returning * into v_req;
    return v_req;
  end if;

  update public.leave_requests set status = 'approved', decision_note = coalesce(p_note, decision_note),
      manager_id = case when v_req.status = 'pending_manager' and not v_hr then v_me else manager_id end,
      manager_decided_at = case when v_req.status = 'pending_manager' and not v_hr then now() else manager_decided_at end,
      hr_id = case when v_hr then v_me else hr_id end,
      hr_decided_at = case when v_hr then now() else hr_decided_at end
   where id = p_request returning * into v_req;
  perform public._leave_balance_move(v_req, -v_req.working_days, v_req.working_days);
  perform public._leave_mark_days(v_req);
  return v_req;
end;
$$;

-- HR bulk decision (Dashboard): only requests already approved by the manager (pending_hr)
create or replace function public.hr_bulk_decide_leaves(p_requests uuid[], p_approve boolean, p_note text default null)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_id uuid;
  v_done uuid[] := '{}';
  v_skip uuid[] := '{}';
begin
  if not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  foreach v_id in array coalesce(p_requests, '{}') loop
    if exists (select 1 from public.leave_requests where id = v_id and tenant_id = public.auth_tenant_id() and status = 'pending_hr') then
      perform public.decide_leave_request(v_id, p_approve, p_note);
      v_done := array_append(v_done, v_id);
    else
      v_skip := array_append(v_skip, v_id);
    end if;
  end loop;
  return jsonb_build_object('decided', to_jsonb(v_done), 'skipped', to_jsonb(v_skip));
end;
$$;

create or replace function public.cancel_leave_request(p_request uuid)
returns public.leave_requests
language plpgsql
security definer
set search_path = ''
as $$
declare v_req public.leave_requests;
begin
  select * into v_req from public.leave_requests
   where id = p_request and employee_id = public.auth_employee_id() for update;
  if not found then raise exception 'not allowed' using errcode = '42501'; end if;
  if v_req.status not in ('pending_manager', 'pending_hr') then
    raise exception 'only pending requests can be cancelled' using errcode = '22023';
  end if;
  update public.leave_requests set status = 'cancelled', cancelled_at = now() where id = p_request returning * into v_req;
  perform public._leave_balance_move(v_req, -v_req.working_days, 0);
  return v_req;
end;
$$;

revoke execute on function public._leave_balance_move(public.leave_requests, numeric, numeric) from public, anon, authenticated;
revoke execute on function public._leave_mark_days(public.leave_requests) from public, anon, authenticated;
do $$
declare f text;
begin
  foreach f in array array[
    'public.submit_leave_request(uuid, date, date, boolean, text, text, text)',
    'public.decide_leave_request(uuid, boolean, text)',
    'public.hr_bulk_decide_leaves(uuid[], boolean, text)',
    'public.cancel_leave_request(uuid)'
  ] loop
    execute format('revoke execute on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated', f);
  end loop;
end;
$$;
