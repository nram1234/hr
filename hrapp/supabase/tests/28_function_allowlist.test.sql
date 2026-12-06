-- A-32 · Only the documented RPCs are callable by app users (guards future migrations).
begin;
select plan(3);

select is(
  (select coalesce(array_agg(p.proname::text order by p.proname), '{}')
     from pg_proc p join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public' and p.prokind = 'f' and has_function_privilege('authenticated', p.oid, 'execute')
      and p.proname not like 'st\_%' and p.proname not like '\_st\_%' and p.proname not like 'postgis%'
      and p.proname not in ('set_updated_at', 'audit_log_immutable')
      and not exists (select 1 from pg_depend d where d.objid = p.oid and d.deptype = 'e')),
  array['adjust_payslip','advance_evaluation_cycle','approve_device_change','attendance_check','auth_employee_id',
        'auth_roles','auth_tenant_id','bind_device','calibrate_result','cancel_leave_request',
        'decide_attendance_exception','decide_leave_request','decide_regularization','decide_timesheets',
        'evaluation_cycle_people','evaluation_cycle_progress','generate_payroll_run','has_any_role','has_role',
        'has_support_grant','hr_bulk_decide_leaves','import_employees','invitable_employees','is_hr','is_manager_of',
        'is_project_manager_of','is_super_admin','leave_request_preview','open_evaluation_cycle',
        'payroll_department_totals','pending_approvals','project_summary','publish_evaluation_cycle',
        'remind_evaluators','report_evaluation_distribution','report_lateness_absence','report_leave_balances',
        'report_monthly_attendance','report_overtime','report_project_hours','report_turnover','reset_device_binding',
        'sa_change_plan','sa_create_tenant','sa_invitable_admins','sa_list_tenants','sa_set_tenant_status',
        'sa_tenant_detail','server_time','set_payroll_run_status','storage_employee','storage_tenant',
        'submit_evaluation','submit_leave_request','submit_regularization','submit_timesheet_week','support_read',
        'team_today','tenant_by_code','tenant_today','tenant_trend','utilization_by_department',
        'web_days_by_employee'],
  'authenticated can execute exactly the documented RPCs');

select is(
  (select coalesce(array_agg(p.proname::text order by p.proname), '{}')
     from pg_proc p join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public' and p.prokind = 'f' and has_function_privilege('anon', p.oid, 'execute')
      and not exists (select 1 from pg_depend d where d.objid = p.oid and d.deptype = 'e')
      and p.proname not in ('set_updated_at', 'audit_log_immutable')),
  array['auth_employee_id','auth_roles','auth_tenant_id','has_any_role','has_role','is_hr','tenant_by_code'],
  'anon can execute only tenant_by_code (+ claim readers that return nothing for anon)');

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
insert into ids values ('t', tests.create_tenant('T-SITELIST')), ('tb', tests.create_tenant('T-SITELIST-B'));
insert into ids values ('hr', tests.create_employee((select v from ids where k = 't'), 'hr@sitelist.test', '{hr}'));
insert into public.branches (id, tenant_id, name_ar) values (gen_random_uuid(), (select v from ids where k = 't'), 'b'),
                                                           (gen_random_uuid(), (select v from ids where k = 'tb'), 'b2');
insert into public.sites (tenant_id, branch_id, name_ar, location, qr_secret)
select tenant_id, id, 's', 'SRID=4326;POINT(31.4913 30.0285)', 'secret' from public.branches
 where tenant_id in ((select v from ids where k = 't'), (select v from ids where k = 'tb'));
select tests.authenticate_as((select v from ids where k = 'hr'));
select is((select (round(lat::numeric, 4), round(lng::numeric, 4))::text from public.site_list),
  '(30.0285,31.4913)', 'site_list gives lat/lng to a real HR user, own tenant only');
select tests.clear_authentication();

select * from finish();
rollback;
