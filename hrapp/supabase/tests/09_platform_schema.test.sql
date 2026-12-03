-- A-09 · Platform & comms tables and constraints.
begin;
select plan(11);

-- 1–7
select has_table('public', t, t || ' exists')
from unnest(array['subscriptions','invoices','usage_snapshots','notifications','push_tokens','audit_log','support_access_grants']) t;

insert into public.plans (id, code, name_ar, name_en, max_employees) values
  ('00000000-0000-0000-0000-0000000000f1', 'test_business', 'الأعمال', 'Business', 200);
insert into public.tenants (id, name, code, plan_id) values
  ('00000000-0000-0000-0000-00000000000a', 'Tenant A', 'T-A', '00000000-0000-0000-0000-0000000000f1');
insert into public.employees (id, tenant_id, full_name_ar, email) values
  ('00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-00000000000a', 'أدمن', 'admin@a.com');
insert into auth.users (id, email) values ('00000000-0000-0000-0000-0000000005a1', 'sa@saas.test');
insert into public.platform_admins (user_id) values ('00000000-0000-0000-0000-0000000005a1');
insert into public.subscriptions (tenant_id, plan_id, seats, status) values
  ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000f1', 200, 'active');
insert into public.audit_log (tenant_id, action, entity) values ('00000000-0000-0000-0000-00000000000a', 'insert', 'test');

-- 8
select throws_ok(
  $$insert into public.subscriptions (tenant_id, plan_id, seats) values
    ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000f1', 50)$$,
  '23505', null, 'one current subscription per tenant');
-- 9
select throws_ok(
  $$update public.audit_log set action = 'tampered'$$,
  '42501', 'audit_log is append-only', 'audit_log rows cannot be changed');
-- 10
select throws_ok(
  $$insert into public.support_access_grants (tenant_id, granted_by, granted_to, scope, reason, expires_at) values
    ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000005a1',
     '{employees}', 'تذكرة دعم', now() + interval '30 days')$$,
  '23514', null, 'support grant longer than 7 days rejected');
-- 11
select lives_ok(
  $$insert into public.support_access_grants (tenant_id, granted_by, granted_to, scope, reason, expires_at) values
    ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000005a1',
     '{employees,attendance}', 'تذكرة دعم', now() + interval '2 days')$$,
  'time-boxed support grant accepted');

select * from finish();
rollback;
