-- A-28 · Auto-close missing check-outs + mark absences (fixed clock). Cairo = UTC+2; 2026-11-29 = Sunday.
begin;
select plan(9);

create temp table ids (k text primary key, v uuid);
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-CR')), ('sh', gen_random_uuid()), ('lt', gen_random_uuid());
update public.tenants set timezone = 'Africa/Cairo' where id = pg_temp.id('t');
insert into public.shifts (id, tenant_id, name_ar, start_time, end_time, grace_minutes) values
  (pg_temp.id('sh'), pg_temp.id('t'), 'صباحي', '09:00', '17:00', 15);
insert into ids values ('forgot', tests.create_employee(pg_temp.id('t'), 'forgot@cr.com')),
                       ('absent', tests.create_employee(pg_temp.id('t'), 'absent@cr.com')),
                       ('onleave', tests.create_employee(pg_temp.id('t'), 'leave@cr.com')),
                       ('done', tests.create_employee(pg_temp.id('t'), 'done@cr.com'));
update public.employees set shift_id = pg_temp.id('sh') where tenant_id = pg_temp.id('t');
-- leave isolation: other tenants' employees must not be touched in assertions (we only look at this tenant)
insert into public.attendance_days (tenant_id, employee_id, work_date, shift_id, status, first_in) values
  (pg_temp.id('t'), pg_temp.id('forgot'), '2026-11-29', pg_temp.id('sh'), 'present', '2026-11-29 08:50+02');
insert into public.attendance_days (tenant_id, employee_id, work_date, shift_id, status, first_in, last_out) values
  (pg_temp.id('t'), pg_temp.id('done'), '2026-11-29', pg_temp.id('sh'), 'present', '2026-11-29 08:50+02', '2026-11-29 17:00+02');
insert into public.leave_types (id, tenant_id, code, name_ar) values (pg_temp.id('lt'), pg_temp.id('t'), 'annual', 'سنوية');
insert into public.leave_requests (tenant_id, employee_id, leave_type_id, start_date, end_date, working_days, status) values
  (pg_temp.id('t'), pg_temp.id('onleave'), pg_temp.id('lt'), '2026-11-29', '2026-11-29', 1, 'approved');

-- 17:30 local: shift over but within the 4 h window → nothing closed; absence deadline 17:15 passed
select public.close_missing_checkouts('2026-11-29 17:30+02');
select is((select auto_closed from public.attendance_days where employee_id = pg_temp.id('forgot')), false,
  'not closed before shift end + 4 h');                                                                         -- 1
select public.mark_absences('2026-11-29 17:30+02');
select is((select status::text from public.attendance_days where employee_id = pg_temp.id('absent') and work_date = '2026-11-29'),
  'absent', 'no check-in after shift end + grace → absent');                                                   -- 2
select ok(not exists (select 1 from public.attendance_days where employee_id = pg_temp.id('onleave') and status = 'absent'),
  'approved leave is not marked absent');                                                                      -- 3
select is((select status::text from public.attendance_days where employee_id = pg_temp.id('done')), 'present', 'present untouched'); -- 4

-- 21:30 local → close the forgotten check-out
select public.close_missing_checkouts('2026-11-29 21:30+02');
select is((select (auto_closed, needs_regularization)::text from public.attendance_days where employee_id = pg_temp.id('forgot')),
  '(t,t)', 'missing check-out auto-closed and flagged');                                                       -- 5
select is((select type from public.notifications where user_id = tests.user_of(pg_temp.id('forgot'))), 'missing_checkout',
  'employee notified');                                                                                        -- 6
select is(public.close_missing_checkouts('2026-11-29 22:00+02'), 0, 'idempotent: closed once');               -- 7

-- before the deadline nobody is absent; weekend never
select is(public.mark_absences('2026-11-27 12:00+02') >= 0, true, 'runs on a Friday');                         -- 8
select ok(not exists (select 1 from public.attendance_days where work_date = '2026-11-27' and employee_id = pg_temp.id('absent')),
  'weekend day (Friday) not marked absent');                                                                   -- 9

select * from finish();
rollback;
