-- A-06 · Leave tables and constraints.
begin;
select plan(8);

select has_table('public', t, t || ' exists')
from unnest(array['leave_types','leave_balances','leave_requests','holidays']) t;

insert into public.tenants (id, name, code) values ('00000000-0000-0000-0000-00000000000a', 'Tenant A', 'T-A');
insert into public.employees (id, tenant_id, full_name_ar, email) values
  ('00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-00000000000a', 'سارة', 'sara@a.com');
insert into public.leave_types (id, tenant_id, code, name_ar) values
  ('00000000-0000-0000-0000-0000000000f1', '00000000-0000-0000-0000-00000000000a', 'annual', 'سنوية');
insert into public.leave_balances (tenant_id, employee_id, leave_type_id, year, entitled, used, pending) values
  ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000f1', 2026, 21, 8, 3);

select is((select available from public.leave_balances where tenant_id = '00000000-0000-0000-0000-00000000000a'), 10.00::numeric, 'available = entitled + carried + adjusted - used - pending');

select throws_ok(
  $$update public.leave_balances set pending = pending + 11 where tenant_id = '00000000-0000-0000-0000-00000000000a'$$,
  '22023', 'insufficient_balance', 'no request can take the balance below zero');

insert into public.leave_requests (tenant_id, employee_id, leave_type_id, start_date, end_date, working_days) values
  ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000f1', '2026-12-10', '2026-12-14', 3);
select throws_ok(
  $$insert into public.leave_requests (tenant_id, employee_id, leave_type_id, start_date, end_date, working_days)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000f1', '2026-12-14', '2026-12-16', 2)$$,
  '23P01', null, 'overlapping live requests rejected');

update public.leave_requests set status = 'cancelled' where tenant_id = '00000000-0000-0000-0000-00000000000a';
select lives_ok(
  $$insert into public.leave_requests (tenant_id, employee_id, leave_type_id, start_date, end_date, working_days)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000f1', '2026-12-14', '2026-12-16', 2)$$,
  'cancelled request no longer blocks the dates');

select * from finish();
rollback;
