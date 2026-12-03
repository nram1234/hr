-- A-10 · Custom access token hook + auth helpers.
begin;
select plan(13);

insert into public.tenants (id, name, code, status) values
  ('00000000-0000-0000-0000-00000000000a', 'Tenant A', 'T-A', 'active'),
  ('00000000-0000-0000-0000-00000000000b', 'Tenant B', 'T-B', 'suspended');
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-0000000000a1', 'manager@a.com'),
  ('00000000-0000-0000-0000-0000000000a2', 'emp@a.com'),
  ('00000000-0000-0000-0000-0000000000b1', 'emp@b.com'),
  ('00000000-0000-0000-0000-0000000005a1', 'sa@saas.test');
insert into public.employees (id, tenant_id, user_id, full_name_ar, email, status, manager_id) values
  ('00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000a1', 'محمد علي', 'manager@a.com', 'active', null),
  ('00000000-0000-0000-0000-0000000000e2', '00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000a2', 'أحمد سمير', 'emp@a.com', 'active', '00000000-0000-0000-0000-0000000000e1'),
  ('00000000-0000-0000-0000-0000000000e3', '00000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-0000000000b1', 'موظف ب', 'emp@b.com', 'active', null);
insert into public.user_roles (tenant_id, user_id, role) values
  ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000a1', 'team_lead'),
  ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000a1', 'hr');
insert into public.platform_admins (user_id) values ('00000000-0000-0000-0000-0000000005a1');

-- hook output
create temp table hook_out as
select public.custom_access_token_hook(jsonb_build_object(
  'user_id', '00000000-0000-0000-0000-0000000000a1',
  'claims', jsonb_build_object('sub', '00000000-0000-0000-0000-0000000000a1', 'role', 'authenticated'))) -> 'claims' as c;

-- 1
select is((select c ->> 'tenant_id' from hook_out), '00000000-0000-0000-0000-00000000000a', 'hook adds tenant_id');
-- 2
select is((select c ->> 'employee_id' from hook_out), '00000000-0000-0000-0000-0000000000e1', 'hook adds employee_id');
-- 3
select is((select c -> 'roles' from hook_out), '["employee","hr","team_lead"]'::jsonb, 'hook adds roles incl. implicit employee');
-- 4
select is((select c ->> 'role' from hook_out), 'authenticated', 'hook keeps existing claims');
-- 5
select ok(
  (public.custom_access_token_hook(jsonb_build_object('user_id', '00000000-0000-0000-0000-0000000000b1', 'claims', '{}'::jsonb))
     -> 'claims' -> 'tenant_id') is null,
  'suspended tenant → no tenant claims');
-- 6
select is(
  public.custom_access_token_hook(jsonb_build_object('user_id', '00000000-0000-0000-0000-0000000005a1', 'claims', '{}'::jsonb))
    -> 'claims' ->> 'platform_admin',
  'true', 'platform admin flag set for Super Admin');

-- helpers, impersonating the manager
select set_config('request.jwt.claims', (select c::text from hook_out), true);
-- 7
select is(public.auth_tenant_id(), '00000000-0000-0000-0000-00000000000a'::uuid, 'auth_tenant_id() reads JWT');
-- 8
select is(public.auth_employee_id(), '00000000-0000-0000-0000-0000000000e1'::uuid, 'auth_employee_id() reads JWT');
-- 9
select ok(public.has_role('team_lead') and public.is_hr(), 'has_role / is_hr');
-- 10
select ok(not public.has_role('executive'), 'has_role false for missing role');
-- 11
select ok(public.is_manager_of('00000000-0000-0000-0000-0000000000e2'), 'is_manager_of direct report');
-- 12
select ok(not public.is_manager_of('00000000-0000-0000-0000-0000000000e3'), 'is_manager_of false across tenants');
-- 13
select ok(not public.is_super_admin(), 'manager is not super admin');

select * from finish();
rollback;
