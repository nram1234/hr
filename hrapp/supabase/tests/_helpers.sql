-- Test helpers. scripts/db.mjs runs this file inside each test's transaction (before the test file),
-- so nothing here survives: it is rolled back with the test. Files starting with "_" are not tests.
--
--   tests.create_tenant(code)                                → tenant id
--   tests.create_employee(tenant, email, roles, manager, wt) → employee id (with auth user + roles)
--   tests.user_of(employee)                                  → auth user id
--   tests.create_super_admin(email)                          → auth user id
--   tests.authenticate_as(employee)                          → act as that employee (role authenticated + JWT claims from the hook)
--   tests.authenticate_as_user(user)                         → same, by auth user id (Super Admin)
--   tests.authenticate_anon()                                → act as anon
--   tests.clear_authentication()                             → back to postgres

create schema if not exists tests;
grant usage on schema tests to authenticated, anon;

create or replace function tests.create_tenant(p_code text, p_status text default 'active')
returns uuid language sql as $$
  insert into public.tenants (name, code, status) values ('Tenant ' || p_code, p_code, p_status) returning id
$$;

create or replace function tests.create_employee(
  p_tenant uuid,
  p_email text,
  p_roles public.app_role[] default '{}',
  p_manager uuid default null,
  p_work_type public.work_type default 'office'
) returns uuid language plpgsql as $$
declare
  v_user uuid := gen_random_uuid();
  v_emp  uuid;
  r      public.app_role;
begin
  insert into auth.users (id, email, aud, role) values (v_user, p_email, 'authenticated', 'authenticated');
  insert into public.employees (tenant_id, user_id, full_name_ar, email, manager_id, work_type, status)
  values (p_tenant, v_user, split_part(p_email, '@', 1), p_email, p_manager, p_work_type, 'active')
  returning id into v_emp;
  foreach r in array p_roles loop
    insert into public.user_roles (tenant_id, user_id, role) values (p_tenant, v_user, r);
  end loop;
  return v_emp;
end;
$$;

create or replace function tests.user_of(p_employee uuid)
returns uuid language sql as $$
  select user_id from public.employees where id = p_employee
$$;

create or replace function tests.create_super_admin(p_email text)
returns uuid language plpgsql as $$
declare v_user uuid := gen_random_uuid();
begin
  insert into auth.users (id, email, aud, role) values (v_user, p_email, 'authenticated', 'authenticated');
  insert into public.platform_admins (user_id) values (v_user);
  return v_user;
end;
$$;

create or replace function tests.authenticate_as_user(p_user uuid)
returns void language plpgsql as $$
declare v_claims jsonb;
begin
  v_claims := public.custom_access_token_hook(jsonb_build_object(
    'user_id', p_user,
    'claims', jsonb_build_object('sub', p_user, 'role', 'authenticated', 'aud', 'authenticated'))) -> 'claims';
  perform set_config('request.jwt.claims', v_claims::text, true);
  perform set_config('request.jwt.claim.sub', p_user::text, true);
  execute 'set local role authenticated';
end;
$$;

create or replace function tests.authenticate_as(p_employee uuid)
returns void language plpgsql as $$
begin
  perform tests.authenticate_as_user(tests.user_of(p_employee));
end;
$$;

create or replace function tests.authenticate_anon()
returns void language plpgsql as $$
begin
  perform set_config('request.jwt.claims', '{"role":"anon"}', true);
  perform set_config('request.jwt.claim.sub', '', true);
  execute 'set local role anon';
end;
$$;

create or replace function tests.clear_authentication()
returns void language plpgsql as $$
begin
  perform set_config('request.jwt.claims', '', true);
  perform set_config('request.jwt.claim.sub', '', true);
  execute 'reset role';
end;
$$;

grant execute on all functions in schema tests to authenticated, anon;
