-- A-14 · RLS for leaves, work and evaluations.
begin;
select plan(16);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('ta', tests.create_tenant('T-A'));
insert into ids values ('hr',   tests.create_employee(pg_temp.id('ta'), 'hr@a.com', '{hr}'));
insert into ids values ('lead', tests.create_employee(pg_temp.id('ta'), 'lead@a.com', '{team_lead,project_manager}'));
insert into ids values ('emp',  tests.create_employee(pg_temp.id('ta'), 'emp@a.com', '{}', pg_temp.id('lead')));
insert into ids values ('emp2', tests.create_employee(pg_temp.id('ta'), 'emp2@a.com'));
insert into ids values ('lt', gen_random_uuid()), ('cy', gen_random_uuid()), ('pr', gen_random_uuid());

insert into public.leave_types (id, tenant_id, code, name_ar) values (pg_temp.id('lt'), pg_temp.id('ta'), 'annual', 'سنوية');
insert into public.leave_balances (tenant_id, employee_id, leave_type_id, year, entitled)
select pg_temp.id('ta'), id, pg_temp.id('lt'), 2026, 21 from public.employees where tenant_id = pg_temp.id('ta');
insert into public.leave_requests (tenant_id, employee_id, leave_type_id, start_date, end_date, working_days, reason, status)
values (pg_temp.id('ta'), pg_temp.id('emp2'), pg_temp.id('lt'), '2026-12-10', '2026-12-14', 3, 'سبب خاص', 'approved');
insert into public.projects (id, tenant_id, name, manager_id) values (pg_temp.id('pr'), pg_temp.id('ta'), 'رُكن', pg_temp.id('lead'));
insert into public.evaluation_cycles (id, tenant_id, type, period_start, period_end, weights, stage)
values (pg_temp.id('cy'), pg_temp.id('ta'), 'monthly', '2026-11-01', '2026-11-30', '{}', 'manager');
insert into public.evaluation_results (tenant_id, cycle_id, employee_id, final_total) values
  (pg_temp.id('ta'), pg_temp.id('cy'), pg_temp.id('emp'), 87);

-- employee
select tests.authenticate_as(pg_temp.id('emp'));
select is((select count(*)::int from public.leave_balances), 1, 'employee sees own balances only');                      -- 1
select is((select count(*)::int from public.leave_requests), 0, 'employee cannot read a colleague''s request (reason)');  -- 2
select is((select count(*)::int from public.leave_calendar), 1, 'team calendar shows colleague''s leave dates');           -- 3
select throws_ok($$select reason from public.leave_calendar$$, '42703', null, 'calendar has no reason column');          -- 4
select throws_ok($$update public.leave_balances set used = 0$$, '42501', null, 'used/pending not client-writable');      -- 5
select is((select count(*)::int from public.evaluation_results), 0, 'unpublished result hidden from employee');           -- 6
select lives_ok($$insert into public.evaluations (tenant_id, cycle_id, employee_id, evaluator_id, kind)
                  values (public.auth_tenant_id(), (select v from ids where k = 'cy'), public.auth_employee_id(), public.auth_employee_id(), 'self')$$,
  'employee creates own self-assessment');                                                                              -- 7
select throws_ok($$insert into public.evaluations (tenant_id, cycle_id, employee_id, evaluator_id, kind)
                   values (public.auth_tenant_id(), (select v from ids where k = 'cy'), (select v from ids where k = 'emp2'), public.auth_employee_id(), 'manager')$$,
  '42501', null, 'employee cannot write a manager evaluation');                                                          -- 8
select lives_ok($$insert into public.timesheet_entries (tenant_id, employee_id, project_id, work_date, minutes)
                  values (public.auth_tenant_id(), public.auth_employee_id(), (select v from ids where k = 'pr'), '2026-12-03', 120)$$,
  'employee logs own timesheet');                                                                                       -- 9
select throws_ok($$insert into public.timesheet_entries (tenant_id, employee_id, project_id, work_date, minutes, status)
                   values (public.auth_tenant_id(), public.auth_employee_id(), (select v from ids where k = 'pr'), '2026-12-03', 60, 'approved')$$,
  '42501', null, 'employee cannot self-approve timesheets');                                                             -- 10
select throws_ok($$insert into public.projects (tenant_id, name) values (public.auth_tenant_id(), 'x')$$,
  '42501', null, 'employee cannot create projects');                                                                     -- 11
select tests.clear_authentication();

-- manager / PM
select tests.authenticate_as(pg_temp.id('lead'));
select is((select count(*)::int from public.leave_balances), 2, 'manager sees own + report balances');                   -- 12
select lives_ok($$insert into public.evaluations (tenant_id, cycle_id, employee_id, evaluator_id, kind)
                  values (public.auth_tenant_id(), (select v from ids where k = 'cy'), (select v from ids where k = 'emp'), public.auth_employee_id(), 'manager')$$,
  'manager rates a direct report');                                                                                     -- 13
select lives_ok($$insert into public.project_members (tenant_id, project_id, employee_id)
                  values (public.auth_tenant_id(), (select v from ids where k = 'pr'), (select v from ids where k = 'emp'))$$,
  'project manager adds members to own project');                                                                       -- 14
select tests.clear_authentication();

-- HR publishes → employee sees result
select tests.authenticate_as(pg_temp.id('hr'));
update public.evaluation_results set published_at = now();
select is((select count(*)::int from public.leave_requests), 1, 'HR sees all requests');                                -- 15
select tests.clear_authentication();
select tests.authenticate_as(pg_temp.id('emp'));
select is((select final_total from public.evaluation_results), 87.00::numeric, 'published result visible to employee'); -- 16
select tests.clear_authentication();

select * from finish();
rollback;
