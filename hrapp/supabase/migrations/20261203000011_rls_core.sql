-- A-12 · RLS for core tables.
-- Pattern: tenant_id = (select auth_tenant_id()) and <role rule>. Policies are `to authenticated` only (anon gets nothing).
-- Roles: employee → own rows; team_lead / project_manager → direct reports (is_manager_of); hr + company_admin (is_hr)
-- → whole tenant read/write; executive → whole tenant read-only; Super Admin → tenants/plans only (no employee data).
-- Writes that need extra checks (device binding, approvals) go through security definer RPCs, not direct DML.

-- ── plans: readable catalog ──────────────────────────────────────────────────
create policy plans_select on public.plans for select to authenticated
  using (active or (select public.is_super_admin()));

-- ── tenants ──────────────────────────────────────────────────────────────────
create policy tenants_select on public.tenants for select to authenticated
  using (id = (select public.auth_tenant_id()) or (select public.is_super_admin()));
-- company profile (name, logo, locale, timezone, weekend, settings) is edited by the company admin
create policy tenants_update on public.tenants for update to authenticated
  using (id = (select public.auth_tenant_id()) and (select public.has_role('company_admin')))
  with check (id = (select public.auth_tenant_id()));
-- plan / status / trial are platform-controlled: only Super Admin RPCs (A-27) change them
revoke update on public.tenants from authenticated;
grant update (name, name_en, country, timezone, default_locale, weekend_days, logo_path, brand_color, settings)
  on public.tenants to authenticated;

-- ── platform_admins ──────────────────────────────────────────────────────────
create policy platform_admins_select on public.platform_admins for select to authenticated
  using (user_id = (select auth.uid()) or (select public.is_super_admin()));

-- ── branches / departments: everyone in the tenant reads, HR writes ──────────
create policy branches_select on public.branches for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy branches_write on public.branches for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

create policy departments_select on public.departments for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy departments_write on public.departments for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

-- ── employees: self, direct manager, HR, executive ───────────────────────────
create policy employees_select on public.employees for select to authenticated
  using (
    tenant_id = (select public.auth_tenant_id())
    and (
      id = (select public.auth_employee_id())
      or (select public.is_hr())
      or (select public.has_role('executive'))
      or public.is_manager_of(id)
    )
  );
create policy employees_write on public.employees for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));
-- user_id is linked by the invite/import flow (service role), never by a client
revoke insert, update on public.employees from authenticated;
grant insert (tenant_id, employee_no, full_name_ar, full_name_en, email, phone, job_title, department_id, branch_id,
              manager_id, work_type, hybrid_schedule, hired_at, status, avatar_path, shift_id)
  on public.employees to authenticated;
grant update (employee_no, full_name_ar, full_name_en, email, phone, job_title, department_id, branch_id,
              manager_id, work_type, hybrid_schedule, hired_at, status, avatar_path, shift_id)
  on public.employees to authenticated;

-- Directory: minimal colleague info for the whole tenant (team calendar, project members, pickers).
-- Runs with the view owner's rights (bypasses employees RLS) but filters to the caller's tenant; no email/phone.
create view public.employee_directory
with (security_barrier = true)
as
select e.id, e.tenant_id, e.full_name_ar, e.full_name_en, e.job_title, e.department_id, e.branch_id,
       e.manager_id, e.work_type, e.avatar_path, e.status
from public.employees e
where e.tenant_id = public.auth_tenant_id()
  and e.status in ('invited', 'active');
revoke all on public.employee_directory from anon, public;
grant select on public.employee_directory to authenticated;

-- ── user_roles: own roles visible; HR reads all; company admin manages ───────
create policy user_roles_select on public.user_roles for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (user_id = (select auth.uid()) or (select public.is_hr())));
create policy user_roles_write on public.user_roles for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.has_role('company_admin')))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.has_role('company_admin')));

-- ── shifts / sites: tenant reads (mobile needs them), HR writes ──────────────
create policy shifts_select on public.shifts for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy shifts_write on public.shifts for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

create policy sites_select on public.sites for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy sites_write on public.sites for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));
-- qr_secret is never readable/writable by clients (rotated via RPC in Phase 2)
revoke select, insert, update on public.sites from authenticated, anon;
grant select (id, tenant_id, branch_id, name_ar, name_en, kind, location, radius_m, address, client_name, project_id,
              allowed_methods, out_of_zone_policy, accuracy_limit_m, wifi_bssids, active, created_at, updated_at)
  on public.sites to authenticated;
grant insert (tenant_id, branch_id, name_ar, name_en, kind, location, radius_m, address, client_name, project_id,
              allowed_methods, out_of_zone_policy, accuracy_limit_m, wifi_bssids, active)
  on public.sites to authenticated;
grant update (branch_id, name_ar, name_en, kind, location, radius_m, address, client_name, project_id,
              allowed_methods, out_of_zone_policy, accuracy_limit_m, wifi_bssids, active)
  on public.sites to authenticated;

-- ── employee_shifts / employee_sites: self, manager, HR/exec read; HR writes ─
create policy employee_shifts_select on public.employee_shifts for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)));
create policy employee_shifts_write on public.employee_shifts for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

create policy employee_sites_select on public.employee_sites for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)));
create policy employee_sites_write on public.employee_sites for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

-- ── devices: read-only for clients (binding/approval via RPCs) ───────────────
create policy devices_select on public.devices for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or public.is_manager_of(employee_id)));
revoke insert, update, delete on public.devices from authenticated, anon;

-- ── location_consents: employee records own consent; HR reads ────────────────
create policy location_consents_select on public.location_consents for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())));
create policy location_consents_insert on public.location_consents for insert to authenticated
  with check (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id()));
revoke update, delete on public.location_consents from authenticated, anon;
