-- A-10 · Auth helpers used by every RLS policy + custom access token hook.
--
-- JWT claims added by the hook (top level): tenant_id, employee_id, roles (text[]), platform_admin (bool).
-- tenant_id / employee_id / roles are read from the JWT (fast; changes apply at next token refresh ≤ 1 h).
-- is_manager_of() and is_super_admin() read tables (security definer) so they are always current.
-- In policies, wrap helpers as (select public.auth_tenant_id()) so Postgres evaluates them once per statement.

create or replace function public.auth_tenant_id()
returns uuid
language sql stable
set search_path = ''
as $$
  select nullif(auth.jwt() ->> 'tenant_id', '')::uuid
$$;

create or replace function public.auth_employee_id()
returns uuid
language sql stable
set search_path = ''
as $$
  select nullif(auth.jwt() ->> 'employee_id', '')::uuid
$$;

create or replace function public.auth_roles()
returns text[]
language sql stable
set search_path = ''
as $$
  select coalesce(
    array(select jsonb_array_elements_text(
      case when jsonb_typeof(auth.jwt() -> 'roles') = 'array' then auth.jwt() -> 'roles' else '[]'::jsonb end)),
    '{}'::text[])
$$;

create or replace function public.has_role(role text)
returns boolean
language sql stable
set search_path = ''
as $$
  select role = any(public.auth_roles())
$$;

create or replace function public.has_any_role(roles text[])
returns boolean
language sql stable
set search_path = ''
as $$
  select public.auth_roles() && roles
$$;

-- HR or company admin: full read/write inside their tenant
create or replace function public.is_hr()
returns boolean
language sql stable
set search_path = ''
as $$
  select public.has_any_role(array['hr', 'company_admin'])
$$;

-- direct reports only (v1: not recursive)
create or replace function public.is_manager_of(target_employee_id uuid)
returns boolean
language sql stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.employees e
    where e.id = target_employee_id
      and e.manager_id = public.auth_employee_id()
      and e.tenant_id = public.auth_tenant_id()
  )
$$;

create or replace function public.is_super_admin()
returns boolean
language sql stable
security definer
set search_path = ''
as $$
  select exists (select 1 from public.platform_admins where user_id = auth.uid())
$$;

revoke execute on function public.is_manager_of(uuid) from public, anon;
revoke execute on function public.is_super_admin() from public, anon;
grant execute on function public.is_manager_of(uuid) to authenticated;
grant execute on function public.is_super_admin() to authenticated;

-- ── custom access token hook ─────────────────────────────────────────────────
-- Enabled in Dashboard → Authentication → Hooks → Custom Access Token → public.custom_access_token_hook
-- (config.toml [auth.hook.custom_access_token] for the CLI).
-- Claims are only issued for an employee whose status is invited/active in a tenant that is trial/active/past_due;
-- suspended employees and suspended/cancelled tenants get a token without tenant claims → RLS returns nothing.
create or replace function public.custom_access_token_hook(event jsonb)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_user_id  uuid := (event ->> 'user_id')::uuid;
  v_claims   jsonb := coalesce(event -> 'claims', '{}'::jsonb);
  v_employee record;
  v_roles    text[];
begin
  select e.id, e.tenant_id
    into v_employee
    from public.employees e
    join public.tenants t on t.id = e.tenant_id
   where e.user_id = v_user_id
     and e.status in ('invited', 'active')
     and t.status in ('trial', 'active', 'past_due');

  if found then
    select coalesce(array_agg(distinct r.role::text order by r.role::text), '{}')
      into v_roles
      from public.user_roles r
     where r.user_id = v_user_id and r.tenant_id = v_employee.tenant_id;
    if not ('employee' = any(v_roles)) then
      v_roles := array_prepend('employee', v_roles);   -- every employee row implies the employee role
    end if;

    v_claims := v_claims
      || jsonb_build_object(
           'tenant_id',   v_employee.tenant_id,
           'employee_id', v_employee.id,
           'roles',       to_jsonb(v_roles));
  else
    v_claims := v_claims - 'tenant_id' - 'employee_id' || jsonb_build_object('roles', '[]'::jsonb);
  end if;

  v_claims := v_claims || jsonb_build_object(
    'platform_admin', exists (select 1 from public.platform_admins where user_id = v_user_id));

  return jsonb_build_object('claims', v_claims);
end;
$$;

revoke execute on function public.custom_access_token_hook(jsonb) from public, anon, authenticated;
grant usage on schema public to supabase_auth_admin;
grant execute on function public.custom_access_token_hook(jsonb) to supabase_auth_admin;
