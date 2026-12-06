-- A-17 · Tenant isolation sweep (spec test 1).
-- For EVERY table/view in public with a tenant_id column (discovered from the catalog, so new tables are covered):
-- a tenant-A user holding every tenant role cannot select, insert, update or delete any tenant-B row.
-- The fixture gives tenant B one row in every table; the test fails if a tenant table has no fixture row.
begin;
select no_plan();

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('ta', tests.create_tenant('T-A')), ('tb', tests.create_tenant('T-B'));
insert into ids values ('a_boss', tests.create_employee(pg_temp.id('ta'), 'boss@a.com',
  '{hr,company_admin,executive,team_lead,project_manager}'));

-- ── fixture: one row per tenant table for tenant B ───────────────────────────
do $$
declare
  tb uuid := (select v from ids where k = 'tb');
  plan_id uuid; br uuid; dep uuid; sh uuid; e1 uuid; e2 uuid; site uuid; dev uuid; ev uuid; lt uuid;
  pr uuid; task uuid; cy uuid; sub uuid; sa uuid; u1 uuid; run uuid;
begin
  insert into public.plans (code, name_ar, name_en) values ('iso_plan', 'باقة', 'Plan') returning id into plan_id;
  insert into public.branches (tenant_id, name_ar) values (tb, 'فرع ب') returning id into br;
  insert into public.departments (tenant_id, name_ar) values (tb, 'قسم ب') returning id into dep;
  insert into public.shifts (tenant_id, name_ar, start_time, end_time) values (tb, 'صباحي', '09:00', '17:00') returning id into sh;
  e1 := tests.create_employee(tb, 'hr@b.com', '{hr,company_admin}');
  e2 := tests.create_employee(tb, 'emp@b.com', '{}', e1);
  u1 := tests.user_of(e1);
  update public.employees set department_id = dep, branch_id = br, shift_id = sh where tenant_id = tb;
  insert into public.employee_shifts (tenant_id, employee_id, shift_id, effective_from) values (tb, e2, sh, '2026-01-01');
  insert into public.sites (tenant_id, branch_id, name_ar, location) values (tb, br, 'موقع ب', 'SRID=4326;POINT(31 30)') returning id into site;
  insert into public.employee_sites (tenant_id, employee_id, site_id) values (tb, e2, site);
  insert into public.devices (tenant_id, employee_id, device_hash, platform, status) values (tb, e2, 'hash-bbbbbbbbbbbbbbbb', 'ios', 'active') returning id into dev;
  insert into public.location_consents (tenant_id, employee_id, text_version) values (tb, e2, 'v1');
  insert into public.attendance_events (tenant_id, employee_id, kind, work_date, position, site_id, device_id, idempotency_key, result)
    values (tb, e2, 'in', '2026-12-03', 'SRID=4326;POINT(31 30)', site, dev, 'iso-key-0001', 'accepted') returning id into ev;
  insert into public.attendance_days (tenant_id, employee_id, work_date, status) values (tb, e2, '2026-12-03', 'present');
  insert into public.regularization_requests (tenant_id, employee_id, work_date, requested_out, reason) values (tb, e2, '2026-12-02', '2026-12-02 17:00+02', 'سبب');
  insert into public.site_visits (tenant_id, employee_id, site_id, check_in_event) values (tb, e2, site, ev);
  insert into public.presence_status (tenant_id, employee_id) values (tb, e2);
  insert into public.leave_types (tenant_id, code, name_ar) values (tb, 'annual', 'سنوية') returning id into lt;
  insert into public.leave_balances (tenant_id, employee_id, leave_type_id, year, entitled) values (tb, e2, lt, 2026, 21);
  insert into public.leave_requests (tenant_id, employee_id, leave_type_id, start_date, end_date, working_days) values (tb, e2, lt, '2026-12-20', '2026-12-21', 2);
  insert into public.holidays (tenant_id, date, name_ar) values (tb, '2026-12-25', 'عطلة');
  insert into public.projects (tenant_id, name, manager_id) values (tb, 'مشروع ب', e1) returning id into pr;
  insert into public.project_members (tenant_id, project_id, employee_id) values (tb, pr, e2);
  insert into public.tasks (tenant_id, project_id, title) values (tb, pr, 'مهمة') returning id into task;
  insert into public.timesheet_entries (tenant_id, employee_id, project_id, task_id, work_date, minutes) values (tb, e2, pr, task, '2026-12-03', 60);
  insert into public.daily_reports (tenant_id, employee_id, work_date) values (tb, e2, '2026-12-03');
  insert into public.evaluation_criteria (tenant_id, name_ar, criteria_group) values (tb, 'التزام', 'discipline');
  insert into public.evaluation_cycles (tenant_id, type, period_start, period_end, weights) values (tb, 'monthly', '2026-11-01', '2026-11-30', '{}') returning id into cy;
  insert into public.evaluations (tenant_id, cycle_id, employee_id, evaluator_id, kind) values (tb, cy, e2, e2, 'self');
  insert into public.evaluation_results (tenant_id, cycle_id, employee_id, final_total, published_at) values (tb, cy, e2, 80, now());
  insert into public.employee_compensation (tenant_id, employee_id, effective_from, base_salary) values (tb, e2, '2026-01-01', 10000);
  insert into public.payroll_runs (tenant_id, period_month, status) values (tb, '2026-11-01', 'published') returning id into run;
  insert into public.payslips (tenant_id, run_id, employee_id, gross, net) values (tb, run, e2, 10000, 10000);
  insert into public.subscriptions (tenant_id, plan_id, seats) values (tb, plan_id, 10) returning id into sub;
  insert into public.invoices (tenant_id, subscription_id, number, amount, currency) values (tb, sub, 'ISO-INV-1', 100, 'EGP');
  insert into public.usage_snapshots (tenant_id, snapshot_date, employee_count, active_employee_count) values (tb, current_date, 2, 2);
  insert into public.notifications (tenant_id, user_id, type, title_ar) values (tb, u1, 'test', 'إشعار');
  insert into public.push_tokens (tenant_id, user_id, token, platform) values (tb, u1, 'iso-token-b', 'android');
  insert into public.audit_log (tenant_id, action, entity) values (tb, 'insert', 'fixture');
  sa := tests.create_super_admin('sa-iso@saas.test');
  insert into public.support_access_grants (tenant_id, granted_by, granted_to, scope, reason, expires_at)
    values (tb, e1, sa, '{employees}', 'سبب', now() + interval '1 day');
end;
$$;

-- tenant tables/views discovered from the catalog
create temp table tenant_objects as
select c.relname::text as name, c.relkind = 'v' as is_view
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
join pg_attribute a on a.attrelid = c.oid and a.attname = 'tenant_id' and not a.attisdropped
where n.nspname = 'public' and c.relkind in ('r', 'v')
order by 1;
grant select on tenant_objects to authenticated;

-- fixture coverage (as postgres): every tenant table must hold a tenant-B row
create temp table fixture_counts (name text primary key, b_rows int);
do $$
declare r record; n int;
begin
  for r in select name from tenant_objects where not is_view loop
    execute format('select count(*) from public.%I where tenant_id = $1', r.name) into n using (select v from ids where k = 'tb');
    insert into fixture_counts values (r.name, n);
  end loop;
end;
$$;
select ok(b_rows > 0, name || ': fixture has a tenant-B row') from fixture_counts order by name;
select ok((select count(*) from tenant_objects where not is_view) >= 35, 'catalog found all tenant tables');

-- ── attack as tenant-A user with every role ──────────────────────────────────
create temp table results (name text, op text, passed boolean, detail text);
grant insert, select on results to authenticated;

select tests.authenticate_as(pg_temp.id('a_boss'));
do $$
declare
  r record; n int;
  tb uuid := (select v from ids where k = 'tb');
begin
  for r in select name, is_view from tenant_objects loop
    -- SELECT
    begin
      execute format('select count(*) from public.%I where tenant_id <> public.auth_tenant_id()', r.name) into n;
      insert into results values (r.name, 'select', n = 0, n || ' foreign rows');
    exception when insufficient_privilege then
      insert into results values (r.name, 'select', true, 'no privilege');
    end;
    continue when r.is_view;
    -- INSERT a row claiming tenant B
    begin
      execute format('insert into public.%I (tenant_id) values ($1)', r.name) using tb;
      insert into results values (r.name, 'insert', false, 'insert succeeded');
    exception
      when insufficient_privilege then insert into results values (r.name, 'insert', true, 'rls/privilege');
      when others then insert into results values (r.name, 'insert', false, 'unexpected ' || sqlstate || ': ' || sqlerrm);
    end;
    -- UPDATE tenant-B rows
    begin
      execute format('update public.%I set tenant_id = tenant_id where tenant_id = $1', r.name) using tb;
      get diagnostics n = row_count;
      insert into results values (r.name, 'update', n = 0, n || ' rows');
    exception
      when insufficient_privilege then insert into results values (r.name, 'update', true, 'no privilege');
      when others then insert into results values (r.name, 'update', false, 'unexpected ' || sqlstate || ': ' || sqlerrm);
    end;
    -- DELETE tenant-B rows
    begin
      execute format('delete from public.%I where tenant_id = $1', r.name) using tb;
      get diagnostics n = row_count;
      insert into results values (r.name, 'delete', n = 0, n || ' rows');
    exception
      when insufficient_privilege then insert into results values (r.name, 'delete', true, 'no privilege');
      when others then insert into results values (r.name, 'delete', false, 'unexpected ' || sqlstate || ': ' || sqlerrm);
    end;
  end loop;
end;
$$;
-- tenants table itself: can only see own tenant
insert into results
select 'tenants', 'select', count(*) = 0, count(*) || ' foreign tenants'
from public.tenants where id <> public.auth_tenant_id();
select tests.clear_authentication();

select ok(passed, name || ' · ' || op || ' (' || detail || ')') from results order by name, op;

-- tenant-B data untouched
do $$
declare r record; n int;
begin
  for r in select name, b_rows from fixture_counts loop
    execute format('select count(*) from public.%I where tenant_id = $1', r.name) into n using (select v from ids where k = 'tb');
    if n <> r.b_rows then raise exception 'tenant-B rows changed in %', r.name; end if;
  end loop;
end;
$$;
select pass('tenant-B row counts unchanged after the attack');

select * from finish();
rollback;
