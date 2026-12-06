-- B-01 · project_summary (health, visibility), decide_timesheets (who may review), submit_timesheet_week,
-- utilization_by_department.
begin;
select plan(17);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-PRJ')), ('tb', tests.create_tenant('T-PRJ-B'));
insert into ids values ('dep', gen_random_uuid());
insert into public.departments (id, tenant_id, name_ar) values (pg_temp.id('dep'), pg_temp.id('t'), 'الموبايل');
insert into ids values ('hr',   tests.create_employee(pg_temp.id('t'), 'hr@prj.test', '{hr}'));
insert into ids values ('exec', tests.create_employee(pg_temp.id('t'), 'exec@prj.test', '{executive}'));
insert into ids values ('pm',   tests.create_employee(pg_temp.id('t'), 'pm@prj.test', '{project_manager}'));
insert into ids values ('lead', tests.create_employee(pg_temp.id('t'), 'lead@prj.test', '{team_lead}'));
insert into ids values ('dev',  tests.create_employee(pg_temp.id('t'), 'dev@prj.test', '{}', pg_temp.id('lead')));
insert into ids values ('out',  tests.create_employee(pg_temp.id('t'), 'out@prj.test'));
insert into ids values ('other', tests.create_employee(pg_temp.id('tb'), 'other@prj.test', '{hr}'));
update public.employees set department_id = pg_temp.id('dep') where id = pg_temp.id('dev');

insert into ids values ('p_ok', gen_random_uuid()), ('p_over', gen_random_uuid()), ('p_risk', gen_random_uuid());
insert into public.projects (id, tenant_id, name, manager_id, hours_budget, end_date, status) values
  (pg_temp.id('p_ok'),   pg_temp.id('t'), 'OK',   pg_temp.id('pm'), 100, current_date + 60, 'active'),
  (pg_temp.id('p_over'), pg_temp.id('t'), 'Over', pg_temp.id('pm'), 10,  current_date + 60, 'active'),
  (pg_temp.id('p_risk'), pg_temp.id('t'), 'Risk', null,             100, current_date + 3,  'active');
insert into public.project_members (tenant_id, project_id, employee_id) values
  (pg_temp.id('t'), pg_temp.id('p_ok'), pg_temp.id('dev')), (pg_temp.id('t'), pg_temp.id('p_over'), pg_temp.id('dev'));

-- dev: 10 h on OK (submitted), 12 h on Over (8 approved + 4 rejected doesn't count), 2 h draft on OK
insert into ids values ('e1', gen_random_uuid()), ('e2', gen_random_uuid()), ('e3', gen_random_uuid()),
                       ('e4', gen_random_uuid()), ('e5', gen_random_uuid());
insert into public.timesheet_entries (id, tenant_id, employee_id, project_id, work_date, minutes, status) values
  (pg_temp.id('e1'), pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('p_ok'),   current_date, 600, 'submitted'),
  (pg_temp.id('e2'), pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('p_over'), current_date, 720, 'approved'),
  (pg_temp.id('e3'), pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('p_over'), current_date, 240, 'rejected'),
  (pg_temp.id('e4'), pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('p_ok'),   current_date, 120, 'draft'),
  (pg_temp.id('e5'), pg_temp.id('t'), pg_temp.id('pm'),  pg_temp.id('p_ok'),   current_date, 60,  'submitted');
insert into public.attendance_days (tenant_id, employee_id, work_date, status, worked_minutes)
values (pg_temp.id('t'), pg_temp.id('dev'), current_date, 'present', 1600);

-- summary as HR
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('hr'));
create temp table s_hr as select * from public.project_summary(current_date);
select tests.clear_authentication();
select is((select health from s_hr where id = pg_temp.id('p_over')), 'over', 'logged hours above budget → over');
select is((select health from s_hr where id = pg_temp.id('p_risk')), 'risk', 'end date within 7 days → risk');
select is((select health from s_hr where id = pg_temp.id('p_ok')), 'ok', 'healthy project → ok');
select is((select logged_hours from s_hr where id = pg_temp.id('p_over')), 12.0, 'rejected minutes are not logged hours');
select is((select (logged_hours, submitted_hours, members)::text from s_hr where id = pg_temp.id('p_ok')), '(13.0,11.0,1)',
  'logged = submitted + draft; submitted hours; active members');

-- visibility
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('out'));
select is((select count(*)::int from public.project_summary()), 0, 'non-member sees no project hours');
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select is((select count(*)::int from public.project_summary()), 2, 'member sees the projects they belong to');
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('other'));
select is((select count(*)::int from public.project_summary()), 0, 'other tenant sees nothing');

-- review: dev can't approve own; out can't approve; PM approves on own project; lead approves direct report
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('out'));
select is((select public.decide_timesheets(array[pg_temp.id('e1')], true) -> 'skipped'), jsonb_build_array(pg_temp.id('e1')),
  'unrelated employee can''t review');
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('pm'));
select is((select public.decide_timesheets(array[pg_temp.id('e5')], true) -> 'skipped'), jsonb_build_array(pg_temp.id('e5')),
  'PM can''t approve their own entry');
select throws_ok($$ select public.decide_timesheets(array[pg_temp.id('e1')], false, '  ') $$, '22023', 'note_required',
  'rejecting needs a note');
select is((select public.decide_timesheets(array[pg_temp.id('e1')], true) -> 'decided'), jsonb_build_array(pg_temp.id('e1')),
  'PM approves a submitted entry on their project');
select tests.clear_authentication();
select is((select (status, reviewer_id = pg_temp.id('pm'))::text from public.timesheet_entries where id = pg_temp.id('e1')),
  '(approved,t)', 'entry approved with reviewer');
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('lead'));
select is((select public.decide_timesheets(array[pg_temp.id('e4')], true) -> 'skipped'), jsonb_build_array(pg_temp.id('e4')),
  'draft entries are not reviewable');

-- weekly submit: dev's draft becomes submitted
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select is(public.submit_timesheet_week(current_date - 3), 2, 'submit_timesheet_week submits own drafts + re-submits rejected entries of the week');

-- utilization: HR yes, plain employee no
select throws_ok($$ select * from public.utilization_by_department(current_date) $$, '42501', 'not allowed',
  'employees can''t read utilization');
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('exec'));
select is((select (attendance_hours, project_hours)::text from public.utilization_by_department(current_date)
            where department_id = pg_temp.id('dep')), '(26.7,28.0)',
  'department attendance vs project hours (all non-rejected entries after the re-submit)');
select tests.clear_authentication();

select * from finish();
rollback;
