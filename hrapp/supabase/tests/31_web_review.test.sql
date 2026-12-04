-- A-38 · web_unusual alert + web days per employee (RLS applies).
begin;
select plan(6);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-WEBREV')), ('tb', tests.create_tenant('T-WEBREV-B'));
update public.tenants set weekend_days = '{}' where id in (pg_temp.id('t'), pg_temp.id('tb'));
insert into ids values ('hr', tests.create_employee(pg_temp.id('t'), 'hr@webrev.test', '{hr}'));
insert into ids values ('office', tests.create_employee(pg_temp.id('t'), 'office@webrev.test'));
insert into ids values ('remote', tests.create_employee(pg_temp.id('t'), 'remote@webrev.test', '{}', null, 'remote'));
insert into ids values ('ok', tests.create_employee(pg_temp.id('t'), 'ok@webrev.test'));
insert into ids values ('other', tests.create_employee(pg_temp.id('tb'), 'other@webrev.test'));
create temp table today as select public.tenant_local_date(pg_temp.id('t')) d;
grant select on today to authenticated;

insert into public.attendance_events (tenant_id, employee_id, kind, work_date, accuracy_m, idempotency_key, result, reject_reason, channel) values
  (pg_temp.id('t'),  pg_temp.id('office'), 'in', (select d from today), 30,  'wr-office-1', 'rejected', 'outside_zone', 'web'),
  (pg_temp.id('t'),  pg_temp.id('office'), 'in', (select d from today), 40,  'wr-office-2', 'pending_exception', null, 'web'),
  (pg_temp.id('t'),  pg_temp.id('remote'), 'in', (select d from today), 900, 'wr-remote-1', 'accepted', null, 'web'),
  (pg_temp.id('t'),  pg_temp.id('ok'),     'in', (select d from today), 20,  'wr-ok-0001', 'accepted', null, 'web'),
  (pg_temp.id('t'),  pg_temp.id('ok'),     'in', (select d from today) - 1, 20, 'wr-ok-0002', 'accepted', null, 'web'),
  (pg_temp.id('t'),  pg_temp.id('ok'),     'in', (select d from today) - 2, 20, 'wr-ok-0003', 'accepted', null, 'mobile'),
  (pg_temp.id('tb'), pg_temp.id('other'),  'in', (select d from today), 20,  'wr-other-1', 'accepted', null, 'web');

select tests.authenticate_as(pg_temp.id('hr'));
create temp table ov as select public.tenant_today() j;
create temp table wd as select * from public.web_days_by_employee((select d from today) - 7, (select d from today));
select tests.clear_authentication();

select ok((select j -> 'alerts' @> jsonb_build_array(jsonb_build_object('type', 'web_unusual', 'employee_id', pg_temp.id('office'), 'count', 2)) from ov),
  'office employee with out-of-zone web attempts → one web_unusual alert counting both');
select ok((select not (j -> 'alerts' @> jsonb_build_array(jsonb_build_object('type', 'web_unusual', 'employee_id', pg_temp.id('remote')))) from ov),
  'remote day is not flagged even with weak accuracy');
select ok((select not (j -> 'alerts' @> jsonb_build_array(jsonb_build_object('type', 'web_unusual', 'employee_id', pg_temp.id('ok')))) from ov),
  'normal web check-in inside the zone is not flagged');
select is((select web_days from wd where employee_id = pg_temp.id('ok')), 2, 'web days count accepted web days only (mobile day excluded)');
select ok(not exists (select 1 from wd where employee_id = pg_temp.id('other')), 'other tenant not counted (RLS)');

select tests.authenticate_as(pg_temp.id('ok'));
select is((select count(*)::int from public.web_days_by_employee((select d from today) - 7, (select d from today))), 1,
  'an employee only sees their own web days');
select tests.clear_authentication();

select * from finish();
rollback;
