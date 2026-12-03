-- A-05 · Attendance tables and their constraints.
begin;
select plan(10);

select has_table('public', t, t || ' exists')
from unnest(array['attendance_events','attendance_days','regularization_requests','site_visits','presence_status']) t;

insert into public.tenants (id, name, code) values ('00000000-0000-0000-0000-00000000000a', 'Tenant A', 'T-A');
insert into public.employees (id, tenant_id, full_name_ar, email) values
  ('00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-00000000000a', 'أحمد', 'ahmed@a.com');

insert into public.attendance_events (tenant_id, employee_id, kind, work_date, idempotency_key, result)
values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', 'in', '2026-12-03', 'key-00000001', 'accepted');

select throws_ok(
  $$insert into public.attendance_events (tenant_id, employee_id, kind, work_date, idempotency_key, result)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', 'in', '2026-12-03', 'key-00000001', 'accepted')$$,
  '23505', null, 'duplicate idempotency key rejected');
select throws_ok(
  $$insert into public.attendance_events (tenant_id, employee_id, kind, work_date, idempotency_key, result)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', 'in', '2026-12-03', 'key-00000002', 'rejected')$$,
  '23514', null, 'rejected event needs a reject_reason');

insert into public.attendance_days (tenant_id, employee_id, work_date, status)
values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '2026-12-03', 'present');
select throws_ok(
  $$insert into public.attendance_days (tenant_id, employee_id, work_date)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '2026-12-03')$$,
  '23505', null, 'one attendance day per employee per date');

insert into public.regularization_requests (tenant_id, employee_id, work_date, requested_out, reason)
values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '2026-11-25', '2026-11-25 17:00+02', 'نسيت أسجل انصراف');
select throws_ok(
  $$insert into public.regularization_requests (tenant_id, employee_id, work_date, requested_out, reason)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '2026-11-25', '2026-11-25 17:30+02', 'تاني')$$,
  '23505', null, 'only one open regularization per day');
select throws_ok(
  $$insert into public.regularization_requests (tenant_id, employee_id, work_date, reason)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '2026-11-26', 'x')$$,
  '23514', null, 'regularization needs a requested time');

select * from finish();
rollback;
