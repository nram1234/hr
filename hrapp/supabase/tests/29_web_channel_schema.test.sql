-- A-36 · Web channel schema.
begin;
select plan(10);

-- 1–3 column
select has_column('public', 'attendance_events', 'channel', 'attendance_events.channel exists');
select col_default_is('public', 'attendance_events', 'channel', 'mobile', 'channel defaults to mobile');

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
insert into ids values ('t', tests.create_tenant('T-WEB'));
insert into ids values ('emp', tests.create_employee((select v from ids where k = 't'), 'emp@web.test'));
insert into ids values ('hr',  tests.create_employee((select v from ids where k = 't'), 'hr@web.test', '{hr}'));

select throws_ok(
  $$insert into public.attendance_events (tenant_id, employee_id, kind, work_date, idempotency_key, result, channel)
    values ((select v from ids where k = 't'), (select v from ids where k = 'emp'), 'in', current_date, 'web-bad-0001', 'accepted', 'fax')$$,
  '23514', null, 'channel limited to mobile/web');

-- 4–5 realtime publication
select ok((select 'channel' = any(attnames) from pg_publication_tables where pubname = 'supabase_realtime' and tablename = 'attendance_events'),
  'Realtime publishes channel');
select ok((select not ('position' = any(attnames)) from pg_publication_tables where pubname = 'supabase_realtime' and tablename = 'attendance_events'),
  'Realtime still excludes position');

-- 6 tenant defaults (new + back-filled)
select is((select (settings -> 'web_check_in_enabled')::boolean from public.tenants where id = (select v from ids where k = 't')), true,
  'new tenants have web check-in on');
select ok(not exists (select 1 from public.tenants where not (settings ? 'web_check_in_enabled' and settings ? 'web_accuracy_limit_m')),
  'every tenant has both web settings keys');

-- 8 web consent
select lives_ok(
  $$insert into public.location_consents (tenant_id, employee_id, text_version, platform)
    values ((select v from ids where k = 't'), (select v from ids where k = 'emp'), 'v1', 'web')$$,
  'consent from the browser accepted');

-- 9–10 clients can read channel; privacy view exposes it
insert into public.attendance_events (tenant_id, employee_id, kind, work_date, position, idempotency_key, result, channel)
values ((select v from ids where k = 't'), (select v from ids where k = 'emp'), 'in', current_date, 'SRID=4326;POINT(31 30)', 'web-ok-0001', 'accepted', 'web');
select tests.authenticate_as((select v from ids where k = 'hr'));
select is((select channel from public.attendance_events where idempotency_key = 'web-ok-0001'), 'web', 'HR reads the channel');
select is((select channel from public.attendance_event_locations where employee_id = (select v from ids where k = 'emp')), 'web',
  'attendance_event_locations exposes channel');
select tests.clear_authentication();

select * from finish();
rollback;
