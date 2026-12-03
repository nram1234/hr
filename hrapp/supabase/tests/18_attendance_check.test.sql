-- A-18 · attendance_check: geofence (spec test 4), day math incl. night shift (5), idempotency (7), anti-cheat.
-- Cairo = UTC+2 in December. 2026-12-06 is a Sunday (work day).
begin;
select plan(30);

create temp table ids (k text primary key, v uuid);
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;
-- 42 m and 380 m north of the HQ centre (1° lat ≈ 111 320 m)
create function pg_temp.lat(meters double precision) returns double precision language sql as $$ select 30.0285 + meters / 111320.0 $$;

insert into ids values ('t', tests.create_tenant('NILE-T'));
update public.tenants set timezone = 'Africa/Cairo' where id = pg_temp.id('t');
insert into ids values ('br1', gen_random_uuid()), ('br2', gen_random_uuid()), ('day', gen_random_uuid()), ('night', gen_random_uuid());
insert into public.branches (id, tenant_id, name_ar) values
  (pg_temp.id('br1'), pg_temp.id('t'), 'المقر'), (pg_temp.id('br2'), pg_temp.id('t'), 'فرع صارم');
insert into public.sites (tenant_id, branch_id, name_ar, location, radius_m) values
  (pg_temp.id('t'), pg_temp.id('br1'), 'المقر · القاهرة الجديدة', 'SRID=4326;POINT(31.4913 30.0285)', 100);
insert into public.sites (tenant_id, branch_id, name_ar, location, radius_m, out_of_zone_policy) values
  (pg_temp.id('t'), pg_temp.id('br2'), 'فرع صارم', 'SRID=4326;POINT(31.4913 30.0285)', 100, 'reject');
insert into public.shifts (id, tenant_id, name_ar, start_time, end_time, grace_minutes, break_minutes) values
  (pg_temp.id('day'),   pg_temp.id('t'), 'صباحي', '09:00', '17:00', 15, 60),
  (pg_temp.id('night'), pg_temp.id('t'), 'ليلي',  '22:00', '06:00', 15, 0);

insert into ids values
  ('office', tests.create_employee(pg_temp.id('t'), 'office@n.com')),
  ('late',   tests.create_employee(pg_temp.id('t'), 'late@n.com')),
  ('grace',  tests.create_employee(pg_temp.id('t'), 'grace@n.com')),
  ('strict', tests.create_employee(pg_temp.id('t'), 'strict@n.com')),
  ('excp',   tests.create_employee(pg_temp.id('t'), 'excp@n.com')),
  ('night_e',tests.create_employee(pg_temp.id('t'), 'night@n.com')),
  ('remote', tests.create_employee(pg_temp.id('t'), 'remote@n.com', '{}', null, 'remote')),
  ('nodev',  tests.create_employee(pg_temp.id('t'), 'nodev@n.com'));
update public.employees set branch_id = pg_temp.id('br1'), shift_id = pg_temp.id('day') where tenant_id = pg_temp.id('t');
update public.employees set branch_id = pg_temp.id('br2') where id = pg_temp.id('strict');
update public.employees set shift_id = pg_temp.id('night') where id = pg_temp.id('night_e');
insert into public.devices (tenant_id, employee_id, device_hash, platform, status)
select pg_temp.id('t'), id, 'device-' || id, 'ios', 'active' from public.employees
where tenant_id = pg_temp.id('t') and id <> pg_temp.id('nodev');

create function pg_temp.chk(emp text, at timestamptz, kind text, meters double precision, key text,
  accuracy double precision default 8, mock boolean default false, offline timestamptz default null, reason text default null)
returns jsonb language sql as $$
  select public._attendance_check(pg_temp.id(emp), at, kind, pg_temp.lat(meters), 31.4913, accuracy, mock,
    'device-' || pg_temp.id(emp), key, 'gps', null, offline, reason, null, 'ios', null, null)
$$;

-- ── geofence ─────────────────────────────────────────────────────────────────
create temp table r1 as select pg_temp.chk('office', '2026-12-06 08:50+02', 'in', 42, 'key-office-in-1') as j;
select is((select j ->> 'result' from r1), 'accepted', '42 m inside 100 m circle → accepted');                         -- 1
select ok((select (j ->> 'distance_m')::numeric between 40 and 44 from r1), 'distance stored ≈ 42 m');                  -- 2
select is((select j -> 'site' ->> 'name_ar' from r1), 'المقر · القاهرة الجديدة', 'receipt names the site');           -- 3
select is((select j -> 'day' ->> 'status' from r1), 'present', 'on time → present');                                   -- 4

select is((pg_temp.chk('strict', '2026-12-06 08:55+02', 'in', 380, 'key-strict-1')) ->> 'reject_reason', 'outside_zone',
  '380 m with reject policy → rejected outside_zone');                                                                 -- 5
select ok((select distance_m between 375 and 385 from public.attendance_events where idempotency_key = 'key-strict-1'),
  'rejected attempt is recorded with its distance');                                                                   -- 6
select is((pg_temp.chk('excp', '2026-12-06 08:55+02', 'in', 380, 'key-excp-0')) ->> 'reject_reason', 'outside_zone',
  'exception policy without a reason → rejected (app offers the exception request)');                                  -- 7
select is((pg_temp.chk('excp', '2026-12-06 08:56+02', 'in', 380, 'key-excp-1', reason => 'اجتماع عند العميل')) ->> 'result',
  'pending_exception', 'exception policy with reason → pending_exception');                                            -- 8

-- ── idempotency (7) ──────────────────────────────────────────────────────────
select is((pg_temp.chk('office', '2026-12-06 08:59+02', 'in', 42, 'key-office-in-1')) ->> 'event_id',
  (select j ->> 'event_id' from r1), 'same idempotency key → same receipt');                                           -- 9
select is((select count(*)::int from public.attendance_events where idempotency_key = 'key-office-in-1'), 1,
  'retry did not create a second event');                                                                              -- 10
select is((pg_temp.chk('office', '2026-12-06 09:30+02', 'in', 42, 'key-office-in-2')) ->> 'reject_reason',
  'already_checked_in', 'second check-in with a new key → already_checked_in');                                        -- 11

-- ── day math (5) ─────────────────────────────────────────────────────────────
create temp table r2 as select pg_temp.chk('office', '2026-12-06 16:30+02', 'out', 42, 'key-office-out-1') as j;
select is((select j ->> 'result' from r2), 'accepted', 'check-out accepted');                                          -- 12
select is((select (j -> 'day' ->> 'early_leave_minutes')::int from r2), 30, 'left 16:30 → 30 min early');             -- 13
select is((select (j -> 'day' ->> 'worked_minutes')::int from r2), 400, '08:50–16:30 minus 60 min break = 400');      -- 14

select is((pg_temp.chk('late', '2026-12-06 09:21+02', 'in', 10, 'key-late-1')) -> 'day' ->> 'late_minutes', '21',
  '09:21 with 15 min grace → 21 min late');                                                                            -- 15
select is((select status::text from public.attendance_days where employee_id = pg_temp.id('late')), 'late', 'status late'); -- 16
select is((pg_temp.chk('grace', '2026-12-06 09:10+02', 'in', 10, 'key-grace-1')) -> 'day' ->> 'late_minutes', '0',
  '09:10 inside grace → not late');                                                                                    -- 17

-- night shift 22:00–06:00
select pg_temp.chk('night_e', '2026-12-06 22:10+02', 'in', 10, 'key-night-in');
create temp table r3 as select pg_temp.chk('night_e', '2026-12-07 06:30+02', 'out', 10, 'key-night-out') as j;
select is((select j ->> 'work_date' from r3), '2026-12-06', 'night check-out counts toward the start date');          -- 18
select is((select (j -> 'day' ->> 'overtime_minutes')::int from r3), 30, 'left 06:30 → 30 min overtime');             -- 19
select is((select (j -> 'day' ->> 'late_minutes')::int from r3), 0, '22:10 inside grace → not late');                  -- 20
select is((select (j -> 'day' ->> 'worked_minutes')::int from r3), 500, '22:10–06:30 = 500 min');                     -- 21
select is((pg_temp.chk('night_e', '2026-12-08 02:00+02', 'in', 10, 'key-night-early')) ->> 'work_date', '2026-12-07',
  'check-in at 02:00 belongs to the previous night''s shift');                                                         -- 22

-- ── anti-cheat ───────────────────────────────────────────────────────────────
select is((pg_temp.chk('grace', '2026-12-07 08:55+02', 'in', 10, 'key-mock', mock => true)) ->> 'reject_reason',
  'mock_location', 'mock location rejected');                                                                          -- 23
select ok((select position is null from public.attendance_events where idempotency_key = 'key-mock'),
  'mock attempt stores no coordinates');                                                                               -- 24
select is((pg_temp.chk('grace', '2026-12-07 08:56+02', 'in', 10, 'key-weak', accuracy => 80)) ->> 'reject_reason',
  'gps_too_weak', 'accuracy 80 m > 50 m limit → gps_too_weak');                                                        -- 25
select is((public._attendance_check(pg_temp.id('nodev'), '2026-12-07 08:55+02', 'in', 30.0285, 31.4913, 8, false,
            'new-phone-hash-123456', 'key-nodev', 'gps', null, null, null, null, 'android', 'Galaxy A54', '14')) ->> 'reject_reason',
  'device_not_bound', 'unbound device rejected');                                                                      -- 26
select is((select status from public.devices where employee_id = pg_temp.id('nodev')), 'pending',
  'pending device request created for HR');                                                                            -- 27
select is((pg_temp.chk('late', '2026-12-07 17:00+02', 'out', 10, 'key-out-no-in')) ->> 'reject_reason', 'no_check_in',
  'check-out without check-in rejected');                                                                              -- 28

-- remote (no circle) + offline late upload
select is((pg_temp.chk('remote', '2026-12-06 09:00+02', 'in', 25000, 'key-remote')) -> 'day' ->> 'status', 'remote',
  'remote day: accepted anywhere, status remote');                                                                     -- 29
create temp table r4 as select pg_temp.chk('grace', '2026-12-08 12:00+02', 'in', 10, 'key-offline',
  offline => '2026-12-08 08:58+02') as j;
select ok((select (j ->> 'uploaded_late')::boolean and (j -> 'day' ->> 'first_in')::timestamptz = '2026-12-08 08:58+02' from r4),
  'offline capture within window → accepted with captured time, flagged late upload');                                 -- 30

select * from finish();
rollback;
