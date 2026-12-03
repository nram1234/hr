-- A-15 · RLS for platform & comms; Super Admin support access through audited RPC only.

-- ── subscriptions / invoices / usage: company admin (own tenant) + Super Admin; writes via platform RPCs ──
create policy subscriptions_select on public.subscriptions for select to authenticated
  using ((tenant_id = (select public.auth_tenant_id()) and (select public.has_role('company_admin')))
         or (select public.is_super_admin()));
revoke insert, update, delete on public.subscriptions from authenticated, anon;

create policy invoices_select on public.invoices for select to authenticated
  using ((tenant_id = (select public.auth_tenant_id()) and (select public.has_role('company_admin')))
         or (select public.is_super_admin()));
revoke insert, update, delete on public.invoices from authenticated, anon;

create policy usage_snapshots_select on public.usage_snapshots for select to authenticated
  using ((tenant_id = (select public.auth_tenant_id()) and (select public.has_role('company_admin')))
         or (select public.is_super_admin()));
revoke insert, update, delete on public.usage_snapshots from authenticated, anon;

-- ── notifications: own only; client may only mark as read ────────────────────
create policy notifications_select on public.notifications for select to authenticated
  using (user_id = (select auth.uid()) and tenant_id = (select public.auth_tenant_id()));
create policy notifications_update on public.notifications for update to authenticated
  using (user_id = (select auth.uid()) and tenant_id = (select public.auth_tenant_id()))
  with check (user_id = (select auth.uid()));
revoke insert, update, delete on public.notifications from authenticated, anon;
grant update (read_at) on public.notifications to authenticated;

-- ── push_tokens: own only ────────────────────────────────────────────────────
create policy push_tokens_own on public.push_tokens for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()) and tenant_id = (select public.auth_tenant_id()));

-- ── audit_log: HR / company admin read own tenant; Super Admin reads platform-level rows ──
create policy audit_log_select on public.audit_log for select to authenticated
  using ((tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
         or (tenant_id is null and (select public.is_super_admin())));
revoke insert, update, delete, truncate on public.audit_log from authenticated, anon;

-- ── support_access_grants: company admin grants/revokes; Super Admin sees grants to self ──
create policy support_access_grants_select on public.support_access_grants for select to authenticated
  using ((tenant_id = (select public.auth_tenant_id()) and (select public.has_role('company_admin')))
         or (granted_to = (select auth.uid()) and (select public.is_super_admin())));
create policy support_access_grants_insert on public.support_access_grants for insert to authenticated
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.has_role('company_admin'))
              and granted_by = (select public.auth_employee_id()) and revoked_at is null);
create policy support_access_grants_revoke on public.support_access_grants for update to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.has_role('company_admin')))
  with check (tenant_id = (select public.auth_tenant_id()) and revoked_by = (select public.auth_employee_id()));
revoke update, delete on public.support_access_grants from authenticated, anon;
grant update (revoked_at, revoked_by) on public.support_access_grants to authenticated;

-- ── Super Admin support access ───────────────────────────────────────────────
create or replace function public.has_support_grant(p_tenant uuid, p_scope text)
returns boolean
language sql stable
security definer
set search_path = ''
as $$
  select public.is_super_admin() and exists (
    select 1 from public.support_access_grants g
    where g.tenant_id = p_tenant
      and g.granted_to = auth.uid()
      and p_scope = any(g.scope)
      and g.revoked_at is null
      and now() >= g.starts_at and now() < g.expires_at
  )
$$;

-- Returns tenant data for one scope as JSON, only with an active grant; every call is audited.
create or replace function public.support_read(p_tenant uuid, p_scope text, p_limit int default 100)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_grant uuid;
  v_rows  jsonb;
  v_limit int := least(greatest(coalesce(p_limit, 100), 1), 500);
begin
  select g.id into v_grant
  from public.support_access_grants g
  where public.is_super_admin()
    and g.tenant_id = p_tenant and g.granted_to = auth.uid() and p_scope = any(g.scope)
    and g.revoked_at is null and now() >= g.starts_at and now() < g.expires_at
  order by g.expires_at desc
  limit 1;

  if v_grant is null then
    raise exception 'no active support grant for this tenant and scope' using errcode = '42501';
  end if;

  if p_scope = 'employees' then
    select coalesce(jsonb_agg(to_jsonb(x)), '[]') into v_rows from (
      select id, employee_no, full_name_ar, full_name_en, email, phone, job_title, department_id, branch_id,
             manager_id, work_type, shift_id, status, hired_at
      from public.employees where tenant_id = p_tenant order by full_name_ar limit v_limit) x;
  elsif p_scope = 'attendance' then
    select coalesce(jsonb_agg(to_jsonb(x)), '[]') into v_rows from (
      select employee_id, work_date, status, first_in, last_out, worked_minutes, late_minutes, auto_closed
      from public.attendance_days where tenant_id = p_tenant order by work_date desc limit v_limit) x;
  elsif p_scope = 'leaves' then
    select coalesce(jsonb_agg(to_jsonb(x)), '[]') into v_rows from (
      select id, employee_id, leave_type_id, start_date, end_date, working_days, status
      from public.leave_requests where tenant_id = p_tenant order by start_date desc limit v_limit) x;
  elsif p_scope = 'settings' then
    select jsonb_build_object(
      'tenant', (select to_jsonb(t) - 'logo_path' from public.tenants t where t.id = p_tenant),
      'shifts', (select coalesce(jsonb_agg(to_jsonb(s)), '[]') from public.shifts s where s.tenant_id = p_tenant),
      'sites',  (select coalesce(jsonb_agg(to_jsonb(s) - 'qr_secret'), '[]') from public.sites s where s.tenant_id = p_tenant),
      'leave_types', (select coalesce(jsonb_agg(to_jsonb(l)), '[]') from public.leave_types l where l.tenant_id = p_tenant))
    into v_rows;
  else
    raise exception 'scope % not supported', p_scope using errcode = '22023';
  end if;

  insert into public.audit_log (tenant_id, actor_user_id, action, entity, context)
  values (p_tenant, auth.uid(), 'support_read', p_scope,
          jsonb_build_object('support_grant_id', v_grant, 'limit', v_limit,
                             'rows', case when jsonb_typeof(v_rows) = 'array' then jsonb_array_length(v_rows) else 1 end));
  return v_rows;
end;
$$;

revoke execute on function public.has_support_grant(uuid, text) from public, anon;
revoke execute on function public.support_read(uuid, text, int) from public, anon;
grant execute on function public.has_support_grant(uuid, text) to authenticated;
grant execute on function public.support_read(uuid, text, int) to authenticated;
