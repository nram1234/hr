-- A-20 · Device binding, exception and regularization decisions.
begin;
select plan(18);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-D')), ('tb', tests.create_tenant('T-X'));
update public.tenants set timezone = 'Africa/Cairo' where id in (pg_temp.id('t'), pg_temp.id('tb'));
insert into ids values ('hr',   tests.create_employee(pg_temp.id('t'), 'hr@d.com', '{hr}'));
insert into ids values ('lead', tests.create_employee(pg_temp.id('t'), 'lead@d.com', '{team_lead}'));
insert into ids values ('emp',  tests.create_employee(pg_temp.id('t'), 'emp@d.com', '{}', pg_temp.id('lead')));
insert into ids values ('peer', tests.create_employee(pg_temp.id('t'), 'peer@d.com'));
insert into ids values ('hrb',  tests.create_employee(pg_temp.id('tb'), 'hr@x.com', '{hr}'));
insert into ids values ('shift', gen_random_uuid());
insert into public.shifts (id, tenant_id, name_ar, start_time, end_time, grace_minutes) values
  (pg_temp.id('shift'), pg_temp.id('t'), 'صباحي', '09:00', '17:00', 15);
update public.employees set shift_id = pg_temp.id('shift') where tenant_id = pg_temp.id('t');

-- ── device binding ───────────────────────────────────────────────────────────
select tests.authenticate_as(pg_temp.id('emp'));
select is(public.bind_device('phone-one-hash-0001', 'ios', 'iPhone 14') ->> 'status', 'active', 'first device binds directly');   -- 1
select is(public.bind_device('phone-one-hash-0001', 'ios') ->> 'status', 'active', 'same device stays active');                     -- 2
select is(public.bind_device('phone-two-hash-0002', 'android', 'Galaxy A54') ->> 'status', 'pending_approval',
  'second device needs HR approval');                                                                                              -- 3
select throws_ok($$select public.approve_device_change((select id from public.devices where status = 'pending'), true)$$,
  '42501', null, 'employee cannot approve own device');                                                                           -- 4
select tests.clear_authentication();
insert into ids select 'pending_dev', id from public.devices where employee_id = pg_temp.id('emp') and status = 'pending';

select tests.authenticate_as(pg_temp.id('hrb'));
select throws_ok($$select public.approve_device_change((select v from ids where k = 'pending_dev'), true)$$,
  '42501', null, 'HR of another tenant cannot approve');                                                                          -- 5
select tests.clear_authentication();

select tests.authenticate_as(pg_temp.id('hr'));
select is((public.approve_device_change(pg_temp.id('pending_dev'), true)).status, 'active', 'HR approves the new device');     -- 6
select tests.clear_authentication();
select is((select count(*)::int from public.devices where employee_id = pg_temp.id('emp') and status = 'active'), 1,
  'still exactly one active device');                                                                                              -- 7
select is((select device_hash from public.devices where employee_id = pg_temp.id('emp') and status = 'active'),
  'phone-two-hash-0002', 'new device is the active one');                                                                         -- 8

select tests.authenticate_as(pg_temp.id('hr'));
select is(public.reset_device_binding(pg_temp.id('emp')), 1, 'HR resets the binding');                                         -- 9
select tests.clear_authentication();

-- ── exception decision ───────────────────────────────────────────────────────
insert into ids values ('ev', gen_random_uuid());
insert into public.attendance_events (id, tenant_id, employee_id, kind, work_date, server_time, idempotency_key, result, exception_reason, distance_m)
values (pg_temp.id('ev'), pg_temp.id('t'), pg_temp.id('emp'), 'in', '2026-11-29', '2026-11-29 08:55+02', 'key-exc-1', 'pending_exception', 'عند العميل', 380);

select tests.authenticate_as(pg_temp.id('peer'));
select throws_ok($$select public.decide_attendance_exception((select v from ids where k = 'ev'), true)$$,
  '42501', null, 'a colleague cannot decide');                                                                                    -- 10
select tests.clear_authentication();
select tests.authenticate_as(pg_temp.id('lead'));
select is(public.decide_attendance_exception(pg_temp.id('ev'), true, 'تمام') ->> 'result', 'accepted', 'manager approves exception'); -- 11
select tests.clear_authentication();
select is((select status::text from public.attendance_days where employee_id = pg_temp.id('emp') and work_date = '2026-11-29'),
  'present', 'approved exception updates the employee''s day');                                                                    -- 12

-- ── regularization ───────────────────────────────────────────────────────────
select tests.authenticate_as(pg_temp.id('emp'));
select is((public.submit_regularization('2026-11-29', null, '2026-11-29 17:05+02', 'نسيت أسجل انصراف')).status::text,
  'pending_manager', 'employee submits regularization to manager');                                                               -- 13
select throws_ok($$select public.submit_regularization('2026-11-29', null, '2026-11-29 17:10+02', 'تاني')$$,
  '23505', null, 'only one open request per day');                                                                               -- 14
select tests.clear_authentication();
insert into ids select 'reg', id from public.regularization_requests where employee_id = pg_temp.id('emp');

select tests.authenticate_as(pg_temp.id('lead'));
select is((public.decide_regularization(pg_temp.id('reg'), true, 'موافق')).status::text, 'approved', 'manager approves');      -- 15
select throws_ok($$select public.decide_regularization((select v from ids where k = 'reg'), true)$$,
  '22023', null, 'cannot decide twice');                                                                                         -- 16
select tests.clear_authentication();
select is((select last_out from public.attendance_days where employee_id = pg_temp.id('emp') and work_date = '2026-11-29'),
  '2026-11-29 17:05+02'::timestamptz, 'approved correction fills the missing check-out');                                         -- 17
select is((select worked_minutes from public.attendance_days where employee_id = pg_temp.id('emp') and work_date = '2026-11-29'),
  490, '08:55–17:05 = 490 worked minutes');                                                                                       -- 18

select * from finish();
rollback;
