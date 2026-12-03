-- A-16 · Audit triggers on sensitive tables.
begin;
select plan(10);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('ta', tests.create_tenant('T-A'));
insert into ids values ('hr',  tests.create_employee(pg_temp.id('ta'), 'hr@a.com', '{hr}'));
insert into ids values ('emp', tests.create_employee(pg_temp.id('ta'), 'emp@a.com'));
insert into public.branches (tenant_id, name_ar) values (pg_temp.id('ta'), 'المقر');
insert into public.sites (tenant_id, branch_id, name_ar, location, qr_secret)
select pg_temp.id('ta'), id, 'المقر', 'SRID=4326;POINT(31.4913 30.0285)', 'top-secret' from public.branches where tenant_id = pg_temp.id('ta');
insert into public.attendance_events (tenant_id, employee_id, kind, work_date, position, idempotency_key, result)
values (pg_temp.id('ta'), pg_temp.id('emp'), 'in', '2026-12-03', 'SRID=4326;POINT(31.5 30.1)', 'key-audit-1', 'pending_exception');
insert into public.leave_types (tenant_id, code, name_ar) values (pg_temp.id('ta'), 'annual', 'سنوية');
insert into public.leave_balances (tenant_id, employee_id, leave_type_id, year, entitled)
select pg_temp.id('ta'), pg_temp.id('emp'), id, 2026, 21 from public.leave_types where tenant_id = pg_temp.id('ta');

create temp table mark as select coalesce(max(id), 0) as last_id from public.audit_log;
grant select on mark to authenticated;
create function pg_temp.new_audit() returns setof public.audit_log language sql as
  $$ select * from public.audit_log where id > (select last_id from mark) $$;

-- 1: attendance insert is not audited (volume), but the decision update is
select is((select count(*)::int from pg_temp.new_audit() where entity = 'attendance_events'), 0, 'attendance inserts are not audited');

-- HR actions as authenticated
select tests.authenticate_as(pg_temp.id('hr'));
update public.employees set job_title = 'Flutter Developer' where id = (select v from ids where k = 'emp');
update public.sites set radius_m = 150;
update public.leave_balances set adjusted = 2;
select tests.clear_authentication();
update public.attendance_events set result = 'accepted', decided_at = now() where idempotency_key = 'key-audit-1';

-- 2
select ok(exists (select 1 from pg_temp.new_audit() a where a.entity = 'employees' and a.action = 'update'
                  and a.before ->> 'job_title' is null and a.after ->> 'job_title' = 'Flutter Developer'),
  'employee update audited with before/after');
-- 3
select is((select actor_user_id from pg_temp.new_audit() where entity = 'employees' and action = 'update' limit 1),
  tests.user_of(pg_temp.id('hr')), 'actor is the HR user');
-- 4
select is((select tenant_id from pg_temp.new_audit() where entity = 'employees' limit 1), pg_temp.id('ta'), 'tenant recorded');
-- 5
select ok(exists (select 1 from pg_temp.new_audit() where entity = 'sites' and (after ->> 'radius_m') = '150'), 'site change audited');
-- 6
select ok(not exists (select 1 from pg_temp.new_audit() where entity = 'sites' and (after ? 'qr_secret' or before ? 'qr_secret')),
  'qr_secret never copied to the audit log');
-- 7
select ok(exists (select 1 from pg_temp.new_audit() where entity = 'leave_balances' and (after ->> 'adjusted')::numeric = 2),
  'balance adjustment audited');
-- 8
select ok(exists (select 1 from pg_temp.new_audit() where entity = 'attendance_events' and action = 'update'
                  and after ->> 'result' = 'accepted' and not (after ? 'position')),
  'exception decision audited without coordinates');

-- 9/10: who can read the log
select tests.authenticate_as(pg_temp.id('hr'));
select ok((select count(*) from public.audit_log where tenant_id = (select v from ids where k = 'ta')) >= 4, 'HR reads tenant audit log');
select tests.clear_authentication();
select tests.authenticate_as(pg_temp.id('emp'));
select is((select count(*)::int from public.audit_log), 0, 'employee cannot read the audit log');
select tests.clear_authentication();

select * from finish();
rollback;
