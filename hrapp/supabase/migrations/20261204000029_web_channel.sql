-- A-36 · Web check-in channel (D20): attendance_events.channel, tenant switches, web consents.

-- ── channel on every attendance event ────────────────────────────────────────
alter table public.attendance_events
  add column channel text not null default 'mobile' check (channel in ('mobile', 'web'));
create index attendance_events_tenant_channel_idx on public.attendance_events(tenant_id, work_date) where channel = 'web';

-- clients read attendance_events through explicit column grants (position stays hidden)
grant select (channel) on public.attendance_events to authenticated;

-- Realtime: same column list as before (no position) + channel
alter publication supabase_realtime drop table public.attendance_events;
alter publication supabase_realtime add table public.attendance_events
  (id, tenant_id, employee_id, kind, work_date, server_time, captured_offline_at, uploaded_late, accuracy_m, distance_m,
   site_id, method, is_mock, result, reject_reason, exception_reason, decided_by, decided_at, created_at, channel);

-- privacy view: append channel (column order of existing columns unchanged)
create or replace view public.attendance_event_locations
with (security_barrier = true)
as
select ev.id, ev.tenant_id, ev.employee_id, ev.kind, ev.work_date, ev.server_time, ev.site_id, ev.result,
       ev.distance_m, ev.accuracy_m,
       extensions.st_y(ev.position::extensions.geometry) as lat,
       extensions.st_x(ev.position::extensions.geometry) as lng,
       ev.channel
from public.attendance_events ev
where ev.position is not null
  and ev.tenant_id = public.auth_tenant_id()
  and (ev.employee_id = public.auth_employee_id() or public.is_hr() or public.is_manager_of(ev.employee_id));

-- ── tenant switches: web_check_in_enabled (default on), web_accuracy_limit_m (null = site/tenant limit) ──
alter table public.tenants alter column settings set default jsonb_build_object(
  'grace_minutes', 15,
  'geofence', jsonb_build_object('radius_m', 100, 'accuracy_limit_m', 50, 'out_of_zone_policy', 'exception'),
  'offline_window_hours', 12,
  'location_retention_days', 90,
  'evaluation_weights', jsonb_build_object('projects', 40, 'kpis', 25, 'discipline', 20, 'behavior', 15),
  'web_check_in_enabled', true,
  'web_accuracy_limit_m', null);

update public.tenants
   set settings = settings
                  || case when settings ? 'web_check_in_enabled' then '{}'::jsonb else '{"web_check_in_enabled": true}'::jsonb end
                  || case when settings ? 'web_accuracy_limit_m' then '{}'::jsonb else '{"web_accuracy_limit_m": null}'::jsonb end
 where not (settings ? 'web_check_in_enabled' and settings ? 'web_accuracy_limit_m');

-- ── consents from the browser ────────────────────────────────────────────────
alter table public.location_consents drop constraint location_consents_platform_check;
alter table public.location_consents
  add constraint location_consents_platform_check check (platform is null or platform in ('ios', 'android', 'web'));
