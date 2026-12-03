-- A-27 · Super Admin platform RPCs. Every function checks is_super_admin() and returns no employee data
-- (only counts). Employee data stays behind support_read() + grants (A-15).

create or replace function public._require_super_admin()
returns void
language plpgsql stable
security definer
set search_path = ''
as $$
begin
  if not public.is_super_admin() then raise exception 'not allowed' using errcode = '42501'; end if;
end;
$$;

-- create a tenant + trial subscription + its company admin (employee, status invited).
-- The admin's auth user + roles (company_admin, hr) are created by the invite-employees function (tenant_admin mode).
create or replace function public.sa_create_tenant(
  p_name text, p_code text, p_admin_name text, p_admin_email text,
  p_name_en text default null, p_country text default 'EG', p_timezone text default 'Africa/Cairo',
  p_plan_code text default 'starter', p_seats int default null, p_trial_days int default 14,
  p_weekend_days smallint[] default '{5,6}', p_default_locale text default 'ar')
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_plan   public.plans;
  v_tenant public.tenants;
  v_admin  uuid;
begin
  perform public._require_super_admin();
  select * into v_plan from public.plans where code = p_plan_code and active;
  if v_plan.id is null then raise exception 'unknown plan' using errcode = '22023'; end if;
  if not exists (select 1 from pg_timezone_names where name = p_timezone) then
    raise exception 'unknown timezone' using errcode = '22023';
  end if;

  insert into public.tenants (name, name_en, code, country, timezone, default_locale, weekend_days, status, plan_id, trial_ends_at)
  values (p_name, p_name_en, upper(trim(p_code)), upper(p_country), p_timezone, p_default_locale, p_weekend_days, 'trial',
          v_plan.id, now() + make_interval(days => greatest(coalesce(p_trial_days, 14), 0)))
  returning * into v_tenant;

  insert into public.subscriptions (tenant_id, plan_id, seats, status, current_period_start, current_period_end)
  values (v_tenant.id, v_plan.id, coalesce(p_seats, v_plan.max_employees, 20), 'trial', now(), v_tenant.trial_ends_at);

  insert into public.employees (tenant_id, full_name_ar, email, status)
  values (v_tenant.id, p_admin_name, lower(trim(p_admin_email)), 'invited')
  returning id into v_admin;

  insert into public.audit_log (tenant_id, actor_user_id, action, entity, entity_id, after)
  values (v_tenant.id, auth.uid(), 'sa_create_tenant', 'tenants', v_tenant.id,
          jsonb_build_object('code', v_tenant.code, 'plan', v_plan.code, 'admin_email', lower(trim(p_admin_email))));

  return jsonb_build_object('tenant_id', v_tenant.id, 'code', v_tenant.code, 'admin_employee_id', v_admin);
end;
$$;

-- Tenants page: KPIs + rows
create or replace function public.sa_list_tenants(p_search text default null, p_status text default null)
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
begin
  perform public._require_super_admin();
  return (
    with rows as (
      select t.id, t.name, t.name_en, t.code, t.country, t.status, t.created_at, t.trial_ends_at,
             p.code as plan_code, p.name_ar as plan_name_ar, p.name_en as plan_name_en,
             s.seats, s.status as subscription_status, s.current_period_end,
             (select count(*) from public.employees e where e.tenant_id = t.id and e.status in ('active', 'invited')) as employees_used
      from public.tenants t
      left join public.plans p on p.id = t.plan_id
      left join public.subscriptions s on s.tenant_id = t.id and s.status <> 'cancelled'
      where (p_search is null or t.name ilike '%' || p_search || '%' or t.code ilike '%' || p_search || '%')
        and (p_status is null or t.status = p_status)
    )
    select jsonb_build_object(
      'kpis', jsonb_build_object(
        'active', (select count(*) from public.tenants where status = 'active'),
        'active_new_this_month', (select count(*) from public.tenants where status = 'active' and created_at >= date_trunc('month', now())),
        'trial', (select count(*) from public.tenants where status = 'trial'),
        'trial_ending_this_week', (select count(*) from public.tenants where status = 'trial' and trial_ends_at < now() + interval '7 days'),
        'employees_total', (select count(*) from public.employees where status in ('active', 'invited')),
        'past_due', (select count(*) from public.tenants where status = 'past_due')),
      'rows', coalesce((select jsonb_agg(to_jsonb(rows) order by rows.name) from rows), '[]')));
end;
$$;

-- Tenant detail: usage, subscription, invoices, support grants (no employee data)
create or replace function public.sa_tenant_detail(p_tenant uuid)
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
begin
  perform public._require_super_admin();
  return (
    select jsonb_build_object(
      'tenant', to_jsonb(t) - 'settings',
      'plan', (select to_jsonb(p) from public.plans p where p.id = t.plan_id),
      'subscription', (select to_jsonb(s) from public.subscriptions s where s.tenant_id = t.id and s.status <> 'cancelled'),
      'usage', (select coalesce(jsonb_agg(jsonb_build_object('date', u.snapshot_date, 'employees', u.employee_count,
                  'active', u.active_employee_count) order by u.snapshot_date), '[]')
                from public.usage_snapshots u where u.tenant_id = t.id and u.snapshot_date > current_date - 90),
      'counts', jsonb_build_object(
        'employees', (select count(*) from public.employees e where e.tenant_id = t.id and e.status in ('active', 'invited')),
        'branches', (select count(*) from public.branches b where b.tenant_id = t.id),
        'sites', (select count(*) from public.sites s where s.tenant_id = t.id),
        'check_ins_7d', (select count(*) from public.attendance_events a where a.tenant_id = t.id and a.server_time > now() - interval '7 days')),
      'invoices', (select coalesce(jsonb_agg(to_jsonb(i) order by i.issued_at desc), '[]') from public.invoices i where i.tenant_id = t.id),
      'support_grants', (select coalesce(jsonb_agg(jsonb_build_object('id', g.id, 'scope', g.scope, 'reason', g.reason,
                  'starts_at', g.starts_at, 'expires_at', g.expires_at, 'revoked_at', g.revoked_at,
                  'active', g.revoked_at is null and now() between g.starts_at and g.expires_at) order by g.created_at desc), '[]')
                from public.support_access_grants g where g.tenant_id = t.id and g.granted_to = auth.uid()))
    from public.tenants t where t.id = p_tenant);
end;
$$;

create or replace function public.sa_set_tenant_status(p_tenant uuid, p_status text, p_reason text default null)
returns public.tenants
language plpgsql
security definer
set search_path = ''
as $$
declare v_t public.tenants;
begin
  perform public._require_super_admin();
  if p_status not in ('trial', 'active', 'past_due', 'suspended', 'cancelled') then
    raise exception 'invalid status' using errcode = '22023';
  end if;
  update public.tenants set status = p_status where id = p_tenant returning * into v_t;
  if v_t.id is null then raise exception 'unknown tenant' using errcode = '22023'; end if;
  update public.subscriptions set status = p_status where tenant_id = p_tenant and status <> 'cancelled';
  insert into public.audit_log (tenant_id, actor_user_id, action, entity, entity_id, after)
  values (p_tenant, auth.uid(), 'sa_set_tenant_status', 'tenants', p_tenant, jsonb_build_object('status', p_status, 'reason', p_reason));
  return v_t;
end;
$$;

create or replace function public.sa_change_plan(p_tenant uuid, p_plan_code text, p_seats int)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare v_plan public.plans;
begin
  perform public._require_super_admin();
  select * into v_plan from public.plans where code = p_plan_code and active;
  if v_plan.id is null then raise exception 'unknown plan' using errcode = '22023'; end if;
  if p_seats is null or p_seats < 1 or (v_plan.max_employees is not null and p_seats > v_plan.max_employees) then
    raise exception 'seats out of range for plan' using errcode = '22023';
  end if;
  update public.tenants set plan_id = v_plan.id where id = p_tenant;
  update public.subscriptions set plan_id = v_plan.id, seats = p_seats where tenant_id = p_tenant and status <> 'cancelled';
  insert into public.audit_log (tenant_id, actor_user_id, action, entity, entity_id, after)
  values (p_tenant, auth.uid(), 'sa_change_plan', 'subscriptions', p_tenant, jsonb_build_object('plan', p_plan_code, 'seats', p_seats));
  return jsonb_build_object('tenant_id', p_tenant, 'plan', v_plan.code, 'seats', p_seats);
end;
$$;

-- invite-employees (tenant_admin mode): Super Admin may invite a tenant's company admin created by sa_create_tenant
create or replace function public.sa_invitable_admins(p_ids uuid[])
returns table (employee_id uuid, tenant_id uuid, email text, phone text, full_name_ar text)
language sql stable
security definer
set search_path = ''
as $$
  select e.id, e.tenant_id, e.email, e.phone, e.full_name_ar
  from public.employees e
  where public.is_super_admin() and e.id = any(p_ids) and e.user_id is null and e.status = 'invited'
    and not exists (select 1 from public.user_roles r where r.tenant_id = e.tenant_id and r.role = 'company_admin')
$$;

revoke execute on function public._require_super_admin() from public, anon, authenticated;
do $$
declare f text;
begin
  foreach f in array array[
    'public.sa_create_tenant(text, text, text, text, text, text, text, text, int, int, smallint[], text)',
    'public.sa_list_tenants(text, text)', 'public.sa_tenant_detail(uuid)',
    'public.sa_set_tenant_status(uuid, text, text)', 'public.sa_change_plan(uuid, text, int)',
    'public.sa_invitable_admins(uuid[])'
  ] loop
    execute format('revoke execute on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated', f);
  end loop;
end;
$$;
