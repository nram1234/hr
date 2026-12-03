-- A-32 · Only the documented RPCs are callable by app users (guards future migrations).
begin;
select plan(2);

select is(
  (select coalesce(array_agg(p.proname::text order by p.proname), '{}')
     from pg_proc p join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public' and p.prokind = 'f' and has_function_privilege('authenticated', p.oid, 'execute')
      and p.proname not like 'st\_%' and p.proname not like '\_st\_%' and p.proname not like 'postgis%'
      and p.proname not in ('set_updated_at', 'audit_log_immutable')
      and not exists (select 1 from pg_depend d where d.objid = p.oid and d.deptype = 'e')),
  array['approve_device_change','attendance_check','auth_employee_id','auth_roles','auth_tenant_id','bind_device',
        'cancel_leave_request','decide_attendance_exception','decide_leave_request','decide_regularization',
        'has_any_role','has_role','has_support_grant','hr_bulk_decide_leaves','import_employees','invitable_employees',
        'is_hr','is_manager_of','is_project_manager_of','is_super_admin','leave_request_preview','pending_approvals',
        'reset_device_binding','sa_change_plan','sa_create_tenant','sa_invitable_admins','sa_list_tenants',
        'sa_set_tenant_status','sa_tenant_detail','storage_employee','storage_tenant','submit_leave_request',
        'submit_regularization','support_read','team_today','tenant_by_code','tenant_today','tenant_trend'],
  'authenticated can execute exactly the documented RPCs');

select is(
  (select coalesce(array_agg(p.proname::text order by p.proname), '{}')
     from pg_proc p join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public' and p.prokind = 'f' and has_function_privilege('anon', p.oid, 'execute')
      and not exists (select 1 from pg_depend d where d.objid = p.oid and d.deptype = 'e')
      and p.proname not in ('set_updated_at', 'audit_log_immutable')),
  array['auth_employee_id','auth_roles','auth_tenant_id','has_any_role','has_role','is_hr','tenant_by_code'],
  'anon can execute only tenant_by_code (+ claim readers that return nothing for anon)');

select * from finish();
rollback;
