-- A-07 · Work tables and constraints.
begin;
select plan(9);

-- 5
select has_table('public', t, t || ' exists')
from unnest(array['projects','project_members','tasks','timesheet_entries','daily_reports']) t;

insert into public.tenants (id, name, code) values ('00000000-0000-0000-0000-00000000000a', 'Tenant A', 'T-A');
insert into public.employees (id, tenant_id, full_name_ar, email) values
  ('00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-00000000000a', 'أحمد', 'ahmed@a.com');
insert into public.projects (id, tenant_id, name, hours_budget) values
  ('00000000-0000-0000-0000-0000000000a1', '00000000-0000-0000-0000-00000000000a', 'تطبيق «رُكن» للتجارة', 800);
insert into public.timesheet_entries (tenant_id, employee_id, project_id, work_date, source, started_at) values
  ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000a1', '2026-12-03', 'timer', now());

-- 6
select throws_ok(
  $$insert into public.timesheet_entries (tenant_id, employee_id, project_id, work_date, source, started_at)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000a1', '2026-12-03', 'timer', now())$$,
  '23505', null, 'only one running timer per employee');
-- 7
select throws_ok(
  $$insert into public.project_members (tenant_id, project_id, employee_id, allocation_pct)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000a1', '00000000-0000-0000-0000-0000000000e1', 120)$$,
  '23514', null, 'allocation above 100% rejected');
-- 8
select throws_ok(
  $$insert into public.daily_reports (tenant_id, employee_id, work_date, plan)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '2026-12-03', '{"a":1}')$$,
  '23514', null, 'daily report plan must be a JSON array');
-- 9
select fk_ok('public', 'sites', array['tenant_id','project_id'], 'public', 'projects', array['tenant_id','id'],
  'sites.project_id references projects within the tenant');

select * from finish();
rollback;
