-- A-23 · Overview / TeamToday aggregates.
-- Uses the real "today" in the tenant timezone; the tenant weekend is emptied so any weekday works.
begin;
select plan(14);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-AG')), ('br', gen_random_uuid());
update public.tenants set weekend_days = '{}' where id = pg_temp.id('t');
insert into public.branches (id, tenant_id, name_ar) values (pg_temp.id('br'), pg_temp.id('t'), 'المقر');
insert into ids values ('hr',   tests.create_employee(pg_temp.id('t'), 'hr@ag.com', '{hr}'));
insert into ids values ('exec', tests.create_employee(pg_temp.id('t'), 'exec@ag.com', '{executive}'));
insert into ids values ('mgr',  tests.create_employee(pg_temp.id('t'), 'mgr@ag.com', '{team_lead}'));
insert into ids values ('p1', tests.create_employee(pg_temp.id('t'), 'p1@ag.com', '{}', pg_temp.id('mgr')));
insert into ids values ('p2', tests.create_employee(pg_temp.id('t'), 'p2@ag.com', '{}', pg_temp.id('mgr')));
insert into ids values ('l1', tests.create_employee(pg_temp.id('t'), 'l1@ag.com', '{}', pg_temp.id('mgr')));
insert into ids values ('r1', tests.create_employee(pg_temp.id('t'), 'r1@ag.com'));
insert into ids values ('v1', tests.create_employee(pg_temp.id('t'), 'v1@ag.com'));
insert into ids values ('a1', tests.create_employee(pg_temp.id('t'), 'a1@ag.com'));
update public.employees set branch_id = pg_temp.id('br') where tenant_id = pg_temp.id('t');

create temp table today as select public.tenant_local_date(pg_temp.id('t')) d;
grant select on today to authenticated;
insert into public.attendance_days (tenant_id, employee_id, work_date, status, late_minutes, first_in)
select pg_temp.id('t'), pg_temp.id(k), (select d from today), s::public.day_status, lm, now()
from (values ('p1', 'present', 0), ('p2', 'late', 20), ('l1', 'leave', 0), ('r1', 'remote', 0), ('a1', 'absent', 0)) x(k, s, lm);
update public.attendance_days set first_in = null where status in ('leave', 'absent');
insert into public.attendance_events (tenant_id, employee_id, kind, work_date, idempotency_key, result, reject_reason)
values (pg_temp.id('t'), pg_temp.id('v1'), 'in', (select d from today), 'mock-ag-1', 'rejected', 'mock_location'),
       (pg_temp.id('t'), pg_temp.id('p1'), 'in', (select d from today), 'exc-ag-1', 'pending_exception', null);
insert into public.devices (tenant_id, employee_id, device_hash, platform, status)
values (pg_temp.id('t'), pg_temp.id('v1'), 'pending-hash-000001', 'android', 'pending');

-- HR overview
select tests.authenticate_as(pg_temp.id('hr'));
create temp table ov as select public.tenant_today() j;
select tests.clear_authentication();
select is((select (j ->> 'total')::int from ov), 9, 'total active employees');                                     -- 1
select is((select (j -> 'counts') - 'holiday' - 'weekend' from ov),
  '{"present":1,"late":1,"remote":1,"field":0,"leave":1,"absent":1,"not_yet":4}'::jsonb, 'KPI counts');            -- 2
select is((select (j ->> 'avg_late_minutes')::int from ov), 20, 'average lateness');                                -- 3
select is((select (j -> 'by_branch' -> 0 ->> 'on_site')::int from ov), 2, 'present + late counted on site per branch'); -- 4
select ok((select j -> 'alerts' @> '[{"type":"mock_location"}]' from ov), 'mock-location alert');                    -- 5
select ok((select j -> 'alerts' @> '[{"type":"device_change"}]' from ov), 'device change alert');                    -- 6
select is((select (j -> 'pending' ->> 'exceptions')::int from ov), 1, 'pending exception counted for HR');           -- 7
select is((select (j -> 'pending' ->> 'devices')::int from ov), 1, 'pending device counted for HR');                 -- 8

-- executive allowed, plain employee not
select tests.authenticate_as(pg_temp.id('exec'));
select lives_ok($$select public.tenant_today()$$, 'executive reads the overview');                                  -- 9
select tests.clear_authentication();
select tests.authenticate_as(pg_temp.id('p1'));
select throws_ok($$select public.tenant_today()$$, '42501', null, 'employee cannot read the overview');            -- 10
select tests.clear_authentication();

-- trend
select tests.authenticate_as(pg_temp.id('hr'));
create temp table tr as select public.tenant_trend(14) j;
select tests.clear_authentication();
select is((select jsonb_array_length(j) from tr), 14, '14 working days');                                            -- 11
select is((select j -> -1 from tr) - 'date', '{"on_time": 2, "late": 1}'::jsonb, 'today: present+remote on time, 1 late'); -- 12

-- team today (manager)
select tests.authenticate_as(pg_temp.id('mgr'));
create temp table tt as select public.team_today() j;
select is((select jsonb_array_length(j -> 'people') from tt), 3, 'manager sees 3 direct reports');                  -- 13
select is((select (j -> 'pending' ) from tt), null, 'team_today has no tenant-wide data');                          -- 14
select tests.clear_authentication();

select * from finish();
rollback;
