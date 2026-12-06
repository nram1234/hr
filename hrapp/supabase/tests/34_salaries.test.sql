-- B-03 · Salaries: payroll generation rules, adjustments, run statuses, and who can read pay (S7-1):
-- HR all; employee own compensation + own published payslips; executive department totals only;
-- managers / project managers / other tenants nothing.
begin;
select plan(30);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-PAY')), ('tb', tests.create_tenant('T-PAY-B'));
insert into ids values ('d1', gen_random_uuid()), ('d2', gen_random_uuid()), ('unpaid', gen_random_uuid());
insert into public.departments (id, tenant_id, name_ar) values
  (pg_temp.id('d1'), pg_temp.id('t'), 'الموبايل'), (pg_temp.id('d2'), pg_temp.id('t'), 'التصميم');
insert into ids values ('hr',     tests.create_employee(pg_temp.id('t'), 'hr@pay.test', '{hr}'));
insert into ids values ('exec',   tests.create_employee(pg_temp.id('t'), 'exec@pay.test', '{executive}'));
insert into ids values ('lead',   tests.create_employee(pg_temp.id('t'), 'lead@pay.test', '{team_lead}'));
insert into ids values ('pm',     tests.create_employee(pg_temp.id('t'), 'pm@pay.test', '{project_manager}'));
insert into ids values ('dev',    tests.create_employee(pg_temp.id('t'), 'dev@pay.test', '{}', pg_temp.id('lead')));
insert into ids values ('dev2',   tests.create_employee(pg_temp.id('t'), 'dev2@pay.test', '{}', pg_temp.id('lead')));
insert into ids values ('newbie', tests.create_employee(pg_temp.id('t'), 'newbie@pay.test', '{}', pg_temp.id('lead')));
insert into ids values ('other',  tests.create_employee(pg_temp.id('tb'), 'other@pay.test', '{hr}'));
update public.employees set department_id = pg_temp.id('d1') where id in (pg_temp.id('dev'), pg_temp.id('newbie'));
update public.employees set department_id = pg_temp.id('d2') where id = pg_temp.id('dev2');
update public.employees set hired_at = '2030-01-17' where id = pg_temp.id('newbie');

insert into public.employee_compensation (tenant_id, employee_id, effective_from, base_salary, housing_allowance) values
  (pg_temp.id('t'), pg_temp.id('dev'), '2029-06-01', 8000, 1000),
  (pg_temp.id('t'), pg_temp.id('dev'), '2030-01-01', 9000, 1500),     -- applies to Jan 2030
  (pg_temp.id('t'), pg_temp.id('dev'), '2030-02-01', 12000, 1500),    -- future, ignored
  (pg_temp.id('t'), pg_temp.id('dev2'), '2029-01-01', 6000, 0),
  (pg_temp.id('t'), pg_temp.id('newbie'), '2030-01-17', 6200, 0),
  (pg_temp.id('t'), pg_temp.id('hr'), '2029-01-01', 20000, 0);

-- dev in Jan 2030: 1 absent day, 30 late minutes, 120 overtime minutes, 2 days of approved unpaid leave
insert into public.attendance_days (tenant_id, employee_id, work_date, status, late_minutes, overtime_minutes) values
  (pg_temp.id('t'), pg_temp.id('dev'), '2030-01-06', 'absent', 0, 0),
  (pg_temp.id('t'), pg_temp.id('dev'), '2030-01-07', 'late', 30, 0),
  (pg_temp.id('t'), pg_temp.id('dev'), '2030-01-08', 'present', 0, 120);
insert into public.leave_types (id, tenant_id, code, name_ar, paid, tracks_balance)
values (pg_temp.id('unpaid'), pg_temp.id('t'), 'unpaid', 'بدون أجر', false, false);
insert into public.leave_requests (tenant_id, employee_id, leave_type_id, start_date, end_date, working_days, status)
values (pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('unpaid'), '2030-01-20', '2030-01-21', 2, 'approved');

-- generate
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('lead'));
select throws_ok($$ select public.generate_payroll_run('2030-01-15') $$, '42501', 'not allowed', 'only HR generates payroll'); -- 1
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('hr'));
create temp table gen as select public.generate_payroll_run('2030-01-15') r;
grant select on gen to authenticated;
select is((select (r ->> 'payslips')::int from gen), 4, 'a payslip for everyone with compensation');              -- 2
select is((select jsonb_array_length(r -> 'missing_compensation') from gen), 3, 'people without compensation are listed'); -- 3
select tests.clear_authentication();
insert into ids select 'run', (r ->> 'run_id')::uuid from gen;
insert into ids select 'ps_dev2', id from public.payslips where employee_id = pg_temp.id('dev2');
select tests.authenticate_as(pg_temp.id('hr'));
select is((select gross from public.payslips where employee_id = pg_temp.id('dev')), 10500.00,
  'compensation in effect at month end (history, not the future raise)');                                            -- 4
-- daily = 10500 / 30 = 350, hourly = 43.75
select is((select (absence_deduction, late_deduction, unpaid_leave_deduction, overtime_pay)::text from public.payslips
            where employee_id = pg_temp.id('dev')), '(350.00,21.88,700.00,131.25)',
  'absence, lateness, unpaid leave and overtime from attendance + leaves');                                          -- 5
select is((select net from public.payslips where employee_id = pg_temp.id('dev')), 9559.37, 'net = gross + overtime − deductions'); -- 6
select is((select gross from public.payslips where employee_id = pg_temp.id('newbie')), 3000.00,
  'hired on the 17th → 15/31 of the month');                                                                          -- 7
select throws_ok(format($$ select public.adjust_payslip(%L, 500) $$, pg_temp.id('ps_dev2')), '22023', 'note_required',
  'an adjustment needs a note');                                                                                       -- 8
select is((select net from public.adjust_payslip(pg_temp.id('ps_dev2'), 500, 'مكافأة')), 6500.00, 'adjustment changes net'); -- 9
select public.generate_payroll_run('2030-01-01');
select is((select net from public.payslips where id = pg_temp.id('ps_dev2')), 6500.00, 'regenerating keeps adjustments'); -- 10

-- visibility while draft
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select is((select count(*)::int from public.payslips), 0, 'draft payslips are hidden from the employee');           -- 11
select is((select count(*)::int from public.employee_compensation), 3, 'the employee reads only their own compensation history'); -- 12
select throws_ok(format($$ insert into public.employee_compensation (tenant_id, employee_id, effective_from, base_salary)
                           values (%L, %L, '2030-03-01', 99999) $$, pg_temp.id('t'), pg_temp.id('dev')),
  '42501', null, 'the employee can''t set their own pay');                                                            -- 13
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('lead'));
select is((select count(*)::int from public.employee_compensation), 0, 'a direct manager reads no compensation');  -- 14
select is((select count(*)::int from public.payslips), 0, 'a direct manager reads no payslips');                   -- 15
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('exec'));
select is((select count(*)::int from public.employee_compensation) + (select count(*)::int from public.payslips), 0,
  'executive reads no per-person pay');                                                                               -- 16
select is((select count(*)::int from public.payroll_department_totals('2030-01-01')), 0,
  'executive sees no totals while the run is a draft');                                                              -- 17
select throws_ok(format($$ select public.set_payroll_run_status(%L, 'approved') $$, pg_temp.id('run')), '42501', 'not allowed',
  'executive can''t approve');                                                                                         -- 18

-- approve → locked
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('hr'));
select is((select status from public.set_payroll_run_status(pg_temp.id('run'), 'approved')), 'approved', 'HR approves the run'); -- 19
select throws_ok(format($$ select public.adjust_payslip(%L, 100, 'x') $$, pg_temp.id('ps_dev2')), '22023', 'run_locked',
  'approved runs can''t be adjusted');                                                                                -- 20
select throws_ok($$ select public.generate_payroll_run('2030-01-01') $$, '22023', 'run_locked', 'approved runs can''t be regenerated'); -- 21
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('exec'));
select is((select (count(*), sum(net) filter (where department_id = pg_temp.id('d1')))::text
             from public.payroll_department_totals('2030-01-01')), '(3,12559.37)',
  'executive: totals per department once approved');                                                                 -- 22

-- publish
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('hr'));
select is((select status from public.set_payroll_run_status(pg_temp.id('run'), 'published')), 'published', 'HR publishes'); -- 23
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select is((select (count(*), max(net))::text from public.payslips), '(1,9559.37)', 'the employee reads only their own published payslip'); -- 24
select is((select count(*)::int from public.payroll_runs where status = 'published'), 1, 'the employee sees the published run period'); -- 25
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('lead'));
select is((select count(*)::int from public.payslips), 0, 'the manager still reads none of the team''s payslips');  -- 26
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('pm'));
select is((select count(*)::int from public.payslips) + (select count(*)::int from public.employee_compensation), 0,
  'a project manager reads no pay');                                                                                 -- 27
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('other'));
select is((select count(*)::int from public.payroll_department_totals('2030-01-01')) + (select count(*)::int from public.payslips), 0,
  'another tenant''s HR sees nothing');                                                                             -- 28
select tests.clear_authentication();
select is((select count(*)::int from public.notifications n join public.employees e on e.user_id = n.user_id
            where n.type = 'payslip_published' and e.tenant_id = pg_temp.id('t')), 4, 'everyone with a payslip is notified'); -- 29
select ok((select count(*) from public.audit_log where entity = 'employee_compensation' and tenant_id = pg_temp.id('t')) >= 6,
  'compensation changes are audited');                                                                                -- 30

select * from finish();
rollback;
