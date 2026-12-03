-- A-13 · Location privacy + attendance RLS (spec test 2).
begin;
select plan(13);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('ta', tests.create_tenant('T-A')), ('tb', tests.create_tenant('T-B'));
insert into ids values ('hr',   tests.create_employee(pg_temp.id('ta'), 'hr@a.com', '{hr}'));
insert into ids values ('lead', tests.create_employee(pg_temp.id('ta'), 'lead@a.com', '{team_lead}'));
insert into ids values ('emp',  tests.create_employee(pg_temp.id('ta'), 'emp@a.com', '{}', pg_temp.id('lead')));
insert into ids values ('emp2', tests.create_employee(pg_temp.id('ta'), 'emp2@a.com'));
insert into ids values ('exec', tests.create_employee(pg_temp.id('ta'), 'exec@a.com', '{executive}'));
insert into ids values ('empb', tests.create_employee(pg_temp.id('tb'), 'emp@b.com', '{hr}'));

insert into public.attendance_events (tenant_id, employee_id, kind, work_date, position, accuracy_m, distance_m, idempotency_key, result)
select tenant_id, id, 'in', '2026-12-03', 'SRID=4326;POINT(31.4915 30.0287)', 8, 42, 'key-' || id, 'accepted'
from public.employees;

-- employee
select tests.authenticate_as(pg_temp.id('emp'));
select throws_ok($$select position from public.attendance_events$$, '42501', null, 'raw position column not readable');   -- 1
select is((select count(*)::int from public.attendance_events), 1, 'employee sees own events only');                       -- 2
select is((select count(*)::int from public.attendance_event_locations), 1, 'employee sees own coordinates');               -- 3
select ok(not exists (select 1 from public.attendance_event_locations where employee_id = pg_temp.id('emp2')),
  'employee cannot read a colleague''s coordinates');                                                                     -- 4
select ok(abs((select lat from public.attendance_event_locations) - 30.0287) < 0.0001, 'lat decoded from geography');     -- 5
select throws_ok($$insert into public.attendance_events (tenant_id, employee_id, kind, work_date, idempotency_key, result)
                   values (public.auth_tenant_id(), public.auth_employee_id(), 'in', current_date, 'forged-key', 'accepted')$$,
  '42501', null, 'employee cannot insert events directly');                                                               -- 6
select lives_ok($$insert into public.presence_status (tenant_id, employee_id, status)
                  values (public.auth_tenant_id(), public.auth_employee_id(), 'meeting')$$, 'employee sets own presence');  -- 7
select tests.clear_authentication();

-- team lead: direct reports only
select tests.authenticate_as(pg_temp.id('lead'));
select is((select count(*)::int from public.attendance_event_locations), 2, 'manager sees own + direct report coordinates'); -- 8
select ok(not exists (select 1 from public.attendance_event_locations where employee_id = pg_temp.id('emp2')),
  'manager cannot see non-report coordinates');                                                                          -- 9
select tests.clear_authentication();

-- HR: whole tenant, never other tenant
select tests.authenticate_as(pg_temp.id('hr'));
select is((select count(*)::int from public.attendance_event_locations), 5, 'HR sees whole tenant coordinates');          -- 10
select ok(not exists (select 1 from public.attendance_event_locations where tenant_id = pg_temp.id('tb')), 'HR sees no other tenant'); -- 11
select tests.clear_authentication();

-- executive: attendance yes, coordinates no
select tests.authenticate_as(pg_temp.id('exec'));
select is((select count(*)::int from public.attendance_events), 5, 'executive reads tenant attendance');                  -- 12
select is((select count(*)::int from public.attendance_event_locations), 1, 'executive sees only own coordinates');       -- 13
select tests.clear_authentication();

select * from finish();
rollback;
