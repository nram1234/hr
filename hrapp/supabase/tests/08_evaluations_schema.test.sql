-- A-08 · Evaluation tables and constraints.
begin;
select plan(7);

-- 1–4
select has_table('public', t, t || ' exists')
from unnest(array['evaluation_criteria','evaluation_cycles','evaluations','evaluation_results']) t;

insert into public.tenants (id, name, code) values ('00000000-0000-0000-0000-00000000000a', 'Tenant A', 'T-A');
insert into public.employees (id, tenant_id, full_name_ar, email) values
  ('00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-00000000000a', 'أحمد', 'ahmed@a.com'),
  ('00000000-0000-0000-0000-0000000000e2', '00000000-0000-0000-0000-00000000000a', 'محمد', 'mohamed@a.com');
insert into public.evaluation_cycles (id, tenant_id, type, period_start, period_end, weights) values
  ('00000000-0000-0000-0000-0000000000c1', '00000000-0000-0000-0000-00000000000a', 'monthly', '2026-11-01', '2026-11-30',
   '{"projects":40,"kpis":25,"discipline":20,"behavior":15}');

-- 5
select throws_ok(
  $$insert into public.evaluations (tenant_id, cycle_id, employee_id, evaluator_id, kind)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000c1',
            '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000e2', 'self')$$,
  '23514', null, 'self evaluation must be by the employee');
-- 6
select throws_ok(
  $$insert into public.evaluation_cycles (tenant_id, type, period_start, period_end, weights)
    values ('00000000-0000-0000-0000-00000000000a', 'monthly', '2026-11-01', '2026-11-30', '{}')$$,
  '23505', null, 'one monthly cycle per period');
-- 7
select throws_ok(
  $$insert into public.evaluation_results (tenant_id, cycle_id, employee_id, final_total)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000c1', '00000000-0000-0000-0000-0000000000e1', 120)$$,
  '23514', null, 'final total capped at 100');

select * from finish();
rollback;
