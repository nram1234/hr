-- A-03 · Core tables exist, RLS is on everywhere in public, composite FKs block cross-tenant references.
begin;
select plan(13);

select has_table('public', t, t || ' exists')
from unnest(array['plans','tenants','platform_admins','branches','departments','employees','user_roles']) t;

-- every table in public must have RLS enabled (guards future migrations too)
select is(
  (select count(*)::int from pg_class c join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'public' and c.relkind = 'r' and not c.relrowsecurity
      and c.relname <> 'spatial_ref_sys'),
  0, 'every public table has RLS enabled');

-- anon / authenticated see nothing without policies
insert into public.tenants (id, name, code) values
  ('00000000-0000-0000-0000-00000000000a', 'Tenant A', 'T-A'),
  ('00000000-0000-0000-0000-00000000000b', 'Tenant B', 'T-B');
insert into public.departments (id, tenant_id, name_ar) values
  ('00000000-0000-0000-0000-0000000000d1', '00000000-0000-0000-0000-00000000000b', 'قسم ب');

set local role authenticated;
select is((select count(*)::int from public.tenants), 0, 'authenticated sees no tenants without policies');
reset role;

-- cross-tenant department reference is rejected by the composite FK
select throws_ok(
  $$insert into public.employees (tenant_id, full_name_ar, email, department_id)
    values ('00000000-0000-0000-0000-00000000000a', 'موظف أ', 'a@a.com', '00000000-0000-0000-0000-0000000000d1')$$,
  '23503', null, 'employee cannot reference a department of another tenant');

-- same-tenant reference works
select lives_ok(
  $$insert into public.employees (tenant_id, full_name_ar, email, department_id)
    values ('00000000-0000-0000-0000-00000000000b', 'موظف ب', 'b@b.com', '00000000-0000-0000-0000-0000000000d1')$$,
  'employee can reference a department of the same tenant');

-- defaults
select is((select weekend_days from public.tenants where code = 'T-A'), '{5,6}'::smallint[], 'weekend defaults to Fri+Sat');
select is((select settings->'geofence'->>'radius_m' from public.tenants where code = 'T-A'), '100', 'geofence radius defaults to 100 m');

select * from finish();
rollback;
