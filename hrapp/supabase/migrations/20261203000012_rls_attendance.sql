-- A-13 · RLS for attendance + location privacy.
-- Raw coordinates (attendance_events.position) are NOT readable from the table by any client.
-- They are exposed only through attendance_event_locations, filtered to: self, direct manager, HR/company admin.
-- Executives read attendance (times, distance, site, result) but never coordinates.
-- All attendance writes go through security definer RPCs / the attendance-check function (service role).

-- ── attendance_events ────────────────────────────────────────────────────────
create policy attendance_events_select on public.attendance_events for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)));
revoke select, insert, update, delete on public.attendance_events from authenticated, anon;
grant select (id, tenant_id, employee_id, kind, work_date, server_time, client_time, captured_offline_at, uploaded_late,
              accuracy_m, distance_m, site_id, method, device_id, is_mock, idempotency_key, result, reject_reason,
              exception_reason, decided_by, decided_at, decision_note, created_at)
  on public.attendance_events to authenticated;

create view public.attendance_event_locations
with (security_barrier = true)
as
select ev.id, ev.tenant_id, ev.employee_id, ev.kind, ev.work_date, ev.server_time, ev.site_id, ev.result,
       ev.distance_m, ev.accuracy_m,
       extensions.st_y(ev.position::extensions.geometry) as lat,
       extensions.st_x(ev.position::extensions.geometry) as lng
from public.attendance_events ev
where ev.position is not null
  and ev.tenant_id = public.auth_tenant_id()
  and (ev.employee_id = public.auth_employee_id() or public.is_hr() or public.is_manager_of(ev.employee_id));
revoke all on public.attendance_event_locations from anon, public;
grant select on public.attendance_event_locations to authenticated;

-- ── attendance_days ──────────────────────────────────────────────────────────
create policy attendance_days_select on public.attendance_days for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)));
revoke insert, update, delete on public.attendance_days from authenticated, anon;

-- ── regularization_requests ──────────────────────────────────────────────────
create policy regularization_requests_select on public.regularization_requests for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or public.is_manager_of(employee_id)));
revoke insert, update, delete on public.regularization_requests from authenticated, anon;

-- ── site_visits ──────────────────────────────────────────────────────────────
create policy site_visits_select on public.site_visits for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)));
revoke insert, update, delete on public.site_visits from authenticated, anon;

-- ── presence_status: employee sets own; team/HR read ─────────────────────────
create policy presence_status_select on public.presence_status for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)));
create policy presence_status_insert on public.presence_status for insert to authenticated
  with check (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id()));
create policy presence_status_update on public.presence_status for update to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id()))
  with check (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id()));
revoke delete on public.presence_status from authenticated, anon;
