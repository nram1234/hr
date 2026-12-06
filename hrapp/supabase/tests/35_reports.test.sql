-- B-04 · Report RPCs: HR / executive only, tenant-scoped, filters, figures per report.
begin;
select plan(14);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-REP')), ('tb', tests.create_tenant('T-REP-B'));
insert into ids values ('d1', gen_random_uuid()), ('d2', gen_random_uuid()), ('lt', gen_random_uuid()), ('prj', gen_random_uuid()),
                       ('cy', gen_random_uuid());
insert into public.departments (id, tenant_id, name_ar) values
  (pg_temp.id('d1'), pg_temp.id('t'), 'الموبايل'), (pg_temp.id('d2'), pg_temp.id('t'), 'التصميم');
insert into ids values ('hr',   tests.create_employee(pg_temp.id('t'), 'hr@rep.test', '{hr}'));
insert into ids values ('exec', tests.create_employee(pg_temp.id('t'), 'exec@rep.test', '{executive}'));
insert into ids values ('dev',  tests.create_employee(pg_temp.id('t'), 'dev@rep.test'));
insert into ids values ('dev2', tests.create_employee(pg_temp.id('t'), 'dev2@rep.test', '{}', null, 'remote'));
insert into ids values ('gone', tests.create_employee(pg_temp.id('t'), 'gone@rep.test'));
insert into ids values ('new',  tests.create_employee(pg_temp.id('t'), 'new@rep.test'));
insert into ids values ('other', tests.create_employee(pg_temp.id('tb'), 'other@rep.test', '{executive}'));
update public.employees set department_id = pg_temp.id('d1') where id in (pg_temp.id('dev'), pg_temp.id('gone'), pg_temp.id('new'));
update public.employees set department_id = pg_temp.id('d2') where id = pg_temp.id('dev2');
update public.employees set hired_at = '2020-01-01' where tenant_id = pg_temp.id('t');
update public.employees set hired_at = current_date where id = pg_temp.id('new');
update public.employees set status = 'terminated' where id = pg_temp.id('gone');            -- audited today

-- Jan 2030: dev late Sun 20 min + Mon 10 min, absent Tue, Wed present with 90 min overtime; dev2 remote Sun
insert into public.attendance_days (tenant_id, employee_id, work_date, status, late_minutes, overtime_minutes, worked_minutes) values
  (pg_temp.id('t'), pg_temp.id('dev'), '2030-01-06', 'late', 20, 0, 0),
  (pg_temp.id('t'), pg_temp.id('dev'), '2030-01-07', 'late', 10, 0, 0),
  (pg_temp.id('t'), pg_temp.id('dev'), '2030-01-08', 'absent', 0, 0, 0),
  (pg_temp.id('t'), pg_temp.id('dev'), '2030-01-09', 'present', 0, 90, 570),
  (pg_temp.id('t'), pg_temp.id('dev2'), '2030-01-06', 'remote', 0, 0, 480);
insert into public.leave_types (id, tenant_id, code, name_ar) values (pg_temp.id('lt'), pg_temp.id('t'), 'annual', 'سنوية');
insert into public.leave_balances (tenant_id, employee_id, leave_type_id, year, entitled, used)
values (pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('lt'), 2030, 21, 5);
insert into public.projects (id, tenant_id, name, hours_budget, status) values (pg_temp.id('prj'), pg_temp.id('t'), 'P', 100, 'active');
insert into public.timesheet_entries (tenant_id, employee_id, project_id, work_date, minutes, status) values
  (pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('prj'), '2030-01-06', 300, 'approved'),
  (pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('prj'), '2030-01-07', 120, 'submitted'),
  (pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('prj'), '2030-01-08', 60, 'rejected');
insert into public.evaluation_cycles (id, tenant_id, type, period_start, period_end, stage, weights)
values (pg_temp.id('cy'), pg_temp.id('t'), 'monthly', '2030-01-01', '2030-01-31', 'published', '{}');
insert into public.evaluation_results (tenant_id, cycle_id, employee_id, final_total, band, published_at) values
  (pg_temp.id('t'), pg_temp.id('cy'), pg_temp.id('dev'), 82, 'good', now()),
  (pg_temp.id('t'), pg_temp.id('cy'), pg_temp.id('dev2'), 91, 'excellent', now());

select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select throws_ok($$ select * from public.report_monthly_attendance('2030-01-01') $$, '42501', 'not allowed',
  'employees can''t run reports');                                                                                     -- 1

select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('exec'));
select is((select (scheduled_days, present_days, late_days, absent_days, worked_hours, overtime_hours)::text
             from public.report_monthly_attendance('2030-01-15') where employee_id = pg_temp.id('dev')),
  '(4,3,2,1,9.5,1.5)', 'monthly attendance: days and hours');                                                         -- 2
select is((select count(*)::int from public.report_monthly_attendance('2030-01-01', pg_temp.id('d2'))), 1, 'department filter'); -- 3
select is((select array_agg(employee_id) from public.report_monthly_attendance('2030-01-01', null, 'remote')),
  array[pg_temp.id('dev2')], 'work type filter');                                                                     -- 4
select is((select (late_days, late_minutes, absent_days, late_by_dow[1], late_by_dow[2])::text
             from public.report_lateness_absence('2030-01-01') where employee_id = pg_temp.id('dev')),
  '(2,30,1,20,10)', 'lateness & absence with late minutes per weekday (Sunday first)');                              -- 5
select is((select employee_id from public.report_lateness_absence('2030-01-01') limit 1), pg_temp.id('dev'),
  'most late first');                                                                                                  -- 6
select is((select array_agg((employee_id = pg_temp.id('dev'))::text || ':' || overtime_hours) from public.report_overtime('2030-01-01')),
  array['true:1.5'], 'overtime lists only people with overtime');                                                     -- 7
select is((select (entitled, used, available)::text from public.report_leave_balances('2030-06-01')), '(21.00,5.00,16.00)',
  'leave balances of the year');                                                                                       -- 8
select is((select (approved_hours, pending_hours, month_hours, total_logged_hours)::text from public.report_project_hours('2030-01-01')),
  '(5.0,2.0,7.0,7.0)', 'project hours: approved / pending, rejected excluded');                                      -- 9
select is((select array_agg(final_total order by final_total desc) from public.report_evaluation_distribution()), array[91.00, 82.00],
  'evaluation results of the latest cycle');                                                                          -- 10
select is((select count(*)::int from public.report_turnover(current_date)), 12, 'turnover: 12 months');               -- 11
select is((select (joined, left_count)::text from public.report_turnover(current_date) order by period_month desc limit 1), '(1,1)',
  'joiners by hire date, leavers by the audited termination');                                                        -- 12

select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('hr'));
select ok((select count(*) from public.report_monthly_attendance('2030-01-01')) > 0, 'HR runs reports');           -- 13
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('other'));
select is((select count(*)::int from public.report_monthly_attendance('2030-01-01') where employee_id = pg_temp.id('dev')), 0,
  'another tenant sees none of these people');                                                                         -- 14
select tests.clear_authentication();

select * from finish();
rollback;
