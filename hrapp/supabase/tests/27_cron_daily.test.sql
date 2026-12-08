-- A-29 · Retention purge, usage snapshot, leave year opening, accrual, carry-over expiry.
begin;
select plan(11);

create temp table ids (k text primary key, v uuid);
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-DJ')), ('annual', gen_random_uuid()), ('casual', gen_random_uuid());
update public.tenants set settings = jsonb_set(settings, '{location_retention_days}', '30') where id = pg_temp.id('t');
insert into ids values ('old', tests.create_employee(pg_temp.id('t'), 'old@dj.com')),
                       ('new', tests.create_employee(pg_temp.id('t'), 'new@dj.com'));
update public.employees set hired_at = '2014-06-01' where id = pg_temp.id('old');
update public.employees set hired_at = '2025-02-01' where id = pg_temp.id('new');

-- retention
insert into public.attendance_events (tenant_id, employee_id, kind, work_date, server_time, position, distance_m, idempotency_key, result)
values (pg_temp.id('t'), pg_temp.id('old'), 'in', '2026-10-01', '2026-10-01 09:00+02', 'SRID=4326;POINT(31 30)', 42, 'old-key-1', 'accepted'),
       (pg_temp.id('t'), pg_temp.id('old'), 'in', '2026-11-29', '2026-11-29 09:00+02', 'SRID=4326;POINT(31 30)', 40, 'new-key-1', 'accepted');
select ok(public.purge_location_data('2026-12-03 12:00+02') >= 1, 'purge ran');                                         -- 1
select is((select (position is null, distance_m)::text from public.attendance_events where idempotency_key = 'old-key-1'),
  '(t,42.00)', 'coordinates older than 30 days nulled, distance kept');                                                  -- 2
select ok((select position is not null from public.attendance_events where idempotency_key = 'new-key-1'), 'recent coordinates kept'); -- 3

-- usage snapshot
select public.snapshot_usage(pg_temp.id('t'), '2026-12-03');
select is((select employee_count from public.usage_snapshots where tenant_id = pg_temp.id('t')), 2, 'usage snapshot counts employees'); -- 4

-- leave year: annual 21, 30 after 10 years, carry-over max 5 expiring after 3 months; casual daily 6/yr
insert into public.leave_types (id, tenant_id, code, name_ar, accrual, carry_over_max, expires_after_months) values
  (pg_temp.id('annual'), pg_temp.id('t'), 'annual', 'سنوية', '{"per_year":21,"by_service_years":[{"years":10,"days":30}],"daily":false}', 5, 3);
insert into public.leave_types (id, tenant_id, code, name_ar, accrual) values
  (pg_temp.id('casual'), pg_temp.id('t'), 'casual', 'عارضة', '{"per_year":6,"daily":true}');
insert into public.leave_balances (tenant_id, employee_id, leave_type_id, year, entitled, used)
values (pg_temp.id('t'), pg_temp.id('old'), pg_temp.id('annual'), 2026, 30, 22);         -- 8 left → carry 5

select is(public.open_leave_year(pg_temp.id('t'), 2027), 4, '2 employees × 2 types opened for 2027');                    -- 5
select is((select (entitled, carried)::text from public.leave_balances where employee_id = pg_temp.id('old') and leave_type_id = pg_temp.id('annual') and year = 2027),
  '(30.00,5.00)', '10+ years → 30 days; carry-over capped at 5');                                                         -- 6
select is((select entitled from public.leave_balances where employee_id = pg_temp.id('new') and leave_type_id = pg_temp.id('annual') and year = 2027),
  21.00::numeric, 'under 10 years → 21 days');                                                                            -- 7
select is((select entitled from public.leave_balances where employee_id = pg_temp.id('new') and leave_type_id = pg_temp.id('casual') and year = 2027),
  0.00::numeric, 'daily type starts at 0');                                                                             -- 8
select public.accrue_daily(pg_temp.id('t'), '2027-01-31');
select is((select entitled from public.leave_balances where employee_id = pg_temp.id('new') and leave_type_id = pg_temp.id('casual') and year = 2027),
  0.51::numeric, 'daily accrual: 6 × 31/365 by Jan 31');                                                                            -- 9

-- expiry on 1 April 2027: old used 2 of the carried days already
update public.leave_balances set used = 32 where employee_id = pg_temp.id('old') and leave_type_id = pg_temp.id('annual') and year = 2027;
select public.expire_carried(pg_temp.id('t'), '2027-04-01');
select is((select carried from public.leave_balances where employee_id = pg_temp.id('old') and leave_type_id = pg_temp.id('annual') and year = 2027),
  2.00::numeric, 'unused carried days expire, consumed ones stay');                                                       -- 10
select is(public.expire_carried(pg_temp.id('t'), '2027-04-02'), 0, 'expiry is idempotent');                             -- 11

select * from finish();
rollback;
