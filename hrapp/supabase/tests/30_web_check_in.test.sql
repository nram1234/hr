-- A-37 · attendance_check with p_channel = 'web' (D20), server_time(), abuse guard.
-- Cairo = UTC+2 in December; 2026-12-06 = Sunday.
begin;
select plan(17);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;
create function pg_temp.lat(m double precision) returns double precision language sql as $$ select 30.0285 + m / 111320.0 $$;

insert into ids values ('t', tests.create_tenant('T-WEBCHK')), ('br', gen_random_uuid()), ('sh', gen_random_uuid());
update public.tenants set timezone = 'Africa/Cairo' where id = pg_temp.id('t');
insert into public.branches (id, tenant_id, name_ar) values (pg_temp.id('br'), pg_temp.id('t'), 'المقر');
insert into public.sites (tenant_id, branch_id, name_ar, location, radius_m) values
  (pg_temp.id('t'), pg_temp.id('br'), 'المقر', 'SRID=4326;POINT(31.4913 30.0285)', 100);
insert into public.shifts (id, tenant_id, name_ar, start_time, end_time, grace_minutes) values
  (pg_temp.id('sh'), pg_temp.id('t'), 'صباحي', '09:00', '17:00', 15);
insert into ids values ('a', tests.create_employee(pg_temp.id('t'), 'a@webchk.test')),
                       ('b', tests.create_employee(pg_temp.id('t'), 'b@webchk.test')),
                       ('c', tests.create_employee(pg_temp.id('t'), 'c@webchk.test')),
                       ('d', tests.create_employee(pg_temp.id('t'), 'd@webchk.test'));
update public.employees set branch_id = pg_temp.id('br'), shift_id = pg_temp.id('sh') where tenant_id = pg_temp.id('t');

-- web call: no device hash, platform web, channel web
create function pg_temp.web(emp text, at timestamptz, kind text, meters double precision, key text,
  accuracy double precision default 20, mock boolean default false, offline timestamptz default null)
returns jsonb language sql as $$
  select public._attendance_check(pg_temp.id(emp), at, kind, pg_temp.lat(meters), 31.4913, accuracy, mock,
    null, key, 'gps', null, offline, null, null, 'web', 'Chrome · macOS', null, 'web')
$$;

-- 1–4 accepted inside the zone, no device needed, channel stored
create temp table r as select pg_temp.web('a', '2026-12-06 08:50+02', 'in', 40, 'web-a-in-0001') j;
select is((select j ->> 'result' from r), 'accepted', 'web check-in inside the zone is accepted without a bound device');
select is((select channel from public.attendance_events where idempotency_key = 'web-a-in-0001'), 'web', 'event stored with channel web');
select ok((select device_id is null and not is_mock from public.attendance_events where idempotency_key = 'web-a-in-0001'),
  'web event has no device and is never flagged as mock');
select is((select count(*)::int from public.devices where employee_id = pg_temp.id('a')), 0, 'web never files a device request');

-- 5–6 idempotency on web
select is((pg_temp.web('a', '2026-12-06 08:52+02', 'in', 40, 'web-a-in-0001')) ->> 'event_id', (select j ->> 'event_id' from r),
  'same idempotency key on web → same receipt');
select is((select count(*)::int from public.attendance_events where idempotency_key = 'web-a-in-0001'), 1, 'no duplicate on retry');

-- 7 mock flag ignored on web (browsers can't detect it)
select is((pg_temp.web('b', '2026-12-06 08:55+02', 'in', 40, 'web-b-in-0001', mock => true)) ->> 'result', 'accepted',
  'p_is_mock is ignored for web');

-- 8 offline capture not allowed on web
select is((pg_temp.web('c', '2026-12-06 09:30+02', 'in', 40, 'web-c-off-0001', offline => '2026-12-06 09:00+02')) ->> 'reject_reason',
  'offline_not_allowed_web', 'web cannot upload offline captures');

-- 9 outside zone still handled by the server
select is((pg_temp.web('c', '2026-12-06 09:31+02', 'in', 640, 'web-c-out-0001')) ->> 'reject_reason', 'outside_zone',
  'web check-in 640 m away → outside_zone');

-- 10–11 web accuracy limit
select is((pg_temp.web('c', '2026-12-06 09:32+02', 'in', 40, 'web-c-acc-0001', accuracy => 80)) ->> 'reject_reason', 'gps_too_weak',
  'tenant limit (50 m) applies to web by default');
update public.tenants set settings = jsonb_set(settings, '{web_accuracy_limit_m}', '150') where id = pg_temp.id('t');
select is((pg_temp.web('c', '2026-12-06 09:33+02', 'in', 40, 'web-c-acc-0002', accuracy => 120)) ->> 'result', 'accepted',
  'web_accuracy_limit_m (150) overrides for web');

-- 12 company switch off
update public.tenants set settings = jsonb_set(settings, '{web_check_in_enabled}', 'false') where id = pg_temp.id('t');
select is((pg_temp.web('d', '2026-12-06 08:58+02', 'in', 40, 'web-d-in-0001')) ->> 'reject_reason', 'web_disabled',
  'web check-in rejected when the company turned it off');

-- 13 mobile unchanged: still needs a bound device
select is((public._attendance_check(pg_temp.id('d'), '2026-12-06 08:59+02', 'in', pg_temp.lat(40), 31.4913, 8, false,
            'phone-hash-0000000001', 'mob-d-in-0001', 'gps', null, null, null, null, 'ios', null, null)) ->> 'reject_reason',
  'device_not_bound', 'mobile channel still requires device binding');
select is((select channel from public.attendance_events where idempotency_key = 'mob-d-in-0001'), 'mobile', 'mobile is the default channel');

-- 15 input validation unchanged
select throws_ok($$select pg_temp.web('d', now(), 'in', 40, 'x') $$, '22023', null, 'short idempotency key still rejected');

-- 16 abuse guard: employee d already has 2 attempts; 8 more = 10; the 11th within 5 minutes is refused (rows of this tx share now())
select tests.clear_authentication();
do $$
declare i int;
begin
  for i in 1..8 loop
    perform pg_temp.web('d', '2026-12-06 10:00+02', 'in', 40, 'web-d-spam-' || lpad(i::text, 4, '0'));
  end loop;
end;
$$;
select throws_ok($$select pg_temp.web('d', '2026-12-06 10:00+02', 'in', 40, 'web-d-spam-0011')$$, '22023', 'too_many_attempts',
  'more than 10 attempts in 5 minutes → too_many_attempts');

-- 17 server_time for the web clock
select tests.authenticate_as(pg_temp.id('a'));
select ok(abs(extract(epoch from public.server_time() - now())) < 1, 'server_time() returns the server clock');
select tests.clear_authentication();

select * from finish();
rollback;
