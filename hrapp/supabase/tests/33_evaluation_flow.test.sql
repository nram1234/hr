-- B-02 · Evaluation flow: open (forms per participant), submit with auto scores + weighted total, visibility of
-- forms and results, stages, calibration, publish (+ notifications), progress for HR / executive.
begin;
select plan(27);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-EVAL')), ('tb', tests.create_tenant('T-EVAL-B'));
insert into ids values ('hr',   tests.create_employee(pg_temp.id('t'), 'hr@eval.test', '{hr}'));
insert into ids values ('exec', tests.create_employee(pg_temp.id('t'), 'exec@eval.test', '{executive}'));
insert into ids values ('lead', tests.create_employee(pg_temp.id('t'), 'lead@eval.test', '{team_lead}'));
insert into ids values ('dev',  tests.create_employee(pg_temp.id('t'), 'dev@eval.test', '{}', pg_temp.id('lead')));
insert into ids values ('dev2', tests.create_employee(pg_temp.id('t'), 'dev2@eval.test', '{}', pg_temp.id('lead')));
insert into ids values ('other', tests.create_employee(pg_temp.id('tb'), 'other@eval.test', '{hr}'));

insert into ids values ('c_proj', gen_random_uuid()), ('c_kpi', gen_random_uuid()), ('c_disc', gen_random_uuid()),
                       ('c_beh', gen_random_uuid()), ('prj', gen_random_uuid());
insert into public.evaluation_criteria (id, tenant_id, name_ar, criteria_group, weight, kind) values
  (pg_temp.id('c_proj'), pg_temp.id('t'), 'مشاريع', 'projects', 100, 'auto'),
  (pg_temp.id('c_kpi'),  pg_temp.id('t'), 'KPIs', 'kpis', 100, 'manual'),
  (pg_temp.id('c_disc'), pg_temp.id('t'), 'انضباط', 'discipline', 100, 'auto'),
  (pg_temp.id('c_beh'),  pg_temp.id('t'), 'سلوك', 'behavior', 100, 'manual');

-- dev in Jan 2030: 10 on-time days × 8 h (discipline 5), on a project with 48 h approved = 60 % (projects 3)
insert into public.projects (id, tenant_id, name, status) values (pg_temp.id('prj'), pg_temp.id('t'), 'P', 'active');
insert into public.project_members (tenant_id, project_id, employee_id) values (pg_temp.id('t'), pg_temp.id('prj'), pg_temp.id('dev'));
insert into public.attendance_days (tenant_id, employee_id, work_date, status, worked_minutes)
select pg_temp.id('t'), pg_temp.id('dev'), g::date, 'present', 480 from generate_series('2030-01-06'::date, '2030-01-15', '1 day') g;
insert into public.timesheet_entries (tenant_id, employee_id, project_id, work_date, minutes, status)
select pg_temp.id('t'), pg_temp.id('dev'), pg_temp.id('prj'), g::date, 480, 'approved'
  from generate_series('2030-01-06'::date, '2030-01-11', '1 day') g;

-- open
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('lead'));
select throws_ok($$ select public.open_evaluation_cycle('monthly', '2030-01-01', '2030-01-31') $$, '42501', 'not allowed',
  'only HR opens a cycle');                                                                                            -- 1
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('hr'));
create temp table opened as
select public.open_evaluation_cycle('monthly', '2030-01-01', '2030-01-31', 'Jan', '{"manager":"2030-02-05"}') r;
grant select on opened to authenticated;
select tests.clear_authentication();
insert into ids select 'cy', (r ->> 'cycle_id')::uuid from opened;
select tests.authenticate_as(pg_temp.id('hr'));
select is((select (r ->> 'self_forms', r ->> 'manager_forms')::text from opened), '(5,2)',
  'one self form per participant, one manager form per person with a manager');                                      -- 2
select throws_ok($$ select public.open_evaluation_cycle('monthly', '2030-01-01', '2030-01-31') $$, '22023', 'cycle_exists',
  'one monthly cycle per period');                                                                                     -- 3
select is((select stage::text from public.evaluation_cycles where id = pg_temp.id('cy')), 'self', 'a new cycle starts at self'); -- 4
select is((select weights ->> 'projects' from public.evaluation_cycles where id = pg_temp.id('cy')), '40',
  'weights are snapshotted from tenant settings');                                                                    -- 5

select tests.clear_authentication();
insert into ids select 'f_dev_self', id from public.evaluations where cycle_id = pg_temp.id('cy') and employee_id = pg_temp.id('dev') and kind = 'self';
insert into ids select 'f_dev_mgr', id from public.evaluations where cycle_id = pg_temp.id('cy') and employee_id = pg_temp.id('dev') and kind = 'manager';
insert into ids select 'f_dev2_mgr', id from public.evaluations where cycle_id = pg_temp.id('cy') and employee_id = pg_temp.id('dev2') and kind = 'manager';
insert into ids select 'f_hr_self', id from public.evaluations where cycle_id = pg_temp.id('cy') and employee_id = pg_temp.id('hr') and kind = 'self';

-- submit
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select throws_ok(format($$ select public.submit_evaluation(%L, jsonb_build_object(%L, 4)) $$, pg_temp.id('f_dev_self'), pg_temp.id('c_kpi')),
  '22023', 'scores_incomplete', 'every manual criterion needs a score');                                              -- 6
select throws_ok(format($$ select public.submit_evaluation(%L, jsonb_build_object(%L, 6, %L, 4)) $$, pg_temp.id('f_dev_self'),
  pg_temp.id('c_kpi'), pg_temp.id('c_beh')), '22023', 'invalid_scores', 'scores are 1..5');                           -- 7
select throws_ok(format($$ select public.submit_evaluation(%L, '{}') $$, pg_temp.id('f_dev_mgr')), '42501', 'not allowed',
  'nobody submits a form they are not the evaluator of');                                                             -- 8
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('lead'));
create temp table sub as
select public.submit_evaluation(pg_temp.id('f_dev_mgr'), jsonb_build_object(pg_temp.id('c_kpi'), 4, pg_temp.id('c_beh'), 5),
                                'جيد') r;
grant select on sub to authenticated;
-- 40×3/5 + 25×4/5 + 20×5/5 + 15×5/5 = 24 + 20 + 20 + 15
select is((select (r ->> 'total')::numeric from sub), 79.00, 'weighted total with auto scores (projects 3, discipline 5)'); -- 9
select is((select (r -> 'auto_scores' ->> pg_temp.id('c_proj')::text) || '/' || (r -> 'auto_scores' ->> pg_temp.id('c_disc')::text) from sub),
  '3/5', 'auto scores: approved timesheets vs attendance, on-time ratio');                                           -- 10
select throws_ok(format($$ select public.submit_evaluation(%L, '{}') $$, pg_temp.id('f_dev_mgr')), '22023', 'already_submitted',
  'a submitted form is final');                                                                                        -- 11
-- dev2: no attendance, no project → only KPIs + behaviour count, scaled to 100: (25×3/5 + 15×4/5) × 100/40
select is((public.submit_evaluation(pg_temp.id('f_dev2_mgr'), jsonb_build_object(pg_temp.id('c_kpi'), 3, pg_temp.id('c_beh'), 4)) ->> 'total')::numeric,
  67.50, 'groups without data drop out and the weights are rescaled');                                                -- 12
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select is((select count(*)::int from public.evaluations where employee_id = pg_temp.id('dev') and kind = 'manager'), 0,
  'the employee does not see the manager''s form');                                                                   -- 13

-- drafts via PostgREST, submission only via the RPC
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select lives_ok(format($$ update public.evaluations set scores = jsonb_build_object(%L, 4), notes = 'مسودة' where id = %L $$,
  pg_temp.id('c_kpi'), pg_temp.id('f_dev_self')), 'the evaluator saves a draft');                                    -- 26
select throws_ok(format($$ update public.evaluations set status = 'submitted', total = 100 where id = %L $$, pg_temp.id('f_dev_self')),
  '42501', null, 'status / total can''t be set directly');                                                           -- 27

-- progress
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('exec'));
select is((public.evaluation_cycle_progress(pg_temp.id('cy')) -> 'manager')::text, '{"done": 2, "total": 2}',
  'executive reads progress: manager forms done/total');                                                              -- 14
select throws_ok(format($$ select public.advance_evaluation_cycle(%L) $$, pg_temp.id('cy')), '42501', 'not allowed',
  'executive is read-only');                                                                                           -- 15
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('other'));
select throws_ok(format($$ select public.evaluation_cycle_progress(%L) $$, pg_temp.id('cy')), '22023', 'not_found',
  'other tenant can''t read the cycle');                                                                              -- 16

-- stages + calibration
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('hr'));
select is(public.advance_evaluation_cycle(pg_temp.id('cy'))::text || ',' || public.advance_evaluation_cycle(pg_temp.id('cy'))::text,
  'manager,calibration', 'self → manager → calibration');                                                             -- 17
select is((select count(*)::int from public.evaluation_results where cycle_id = pg_temp.id('cy')), 2,
  'calibration computes draft results from submitted manager forms');                                                -- 18
select throws_ok(format($$ select public.submit_evaluation(%L, '{}') $$, pg_temp.id('f_hr_self')), '22023', 'stage_closed',
  'self forms close after the manager stage');                                                                         -- 19
select is((select (calibrated_from, final_total, band)::text from public.calibrate_result(pg_temp.id('cy'), pg_temp.id('dev2'), 72, 'معايرة')),
  '(67.50,72.00,good)', 'HR calibrates a result and the computed total is kept');                                    -- 20
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select is((select count(*)::int from public.evaluation_results), 0, 'unpublished results are hidden from the employee'); -- 21

-- publish
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('hr'));
select is(public.publish_evaluation_cycle(pg_temp.id('cy')), 2, 'publish stamps the results');                       -- 22
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('dev'));
select is((select (count(*), max(final_total), max(band), max(breakdown ->> 'projects'))::text from public.evaluation_results),
  '(1,79.00,good,24.0)', 'the employee sees only their own published result with the breakdown');                   -- 23
select tests.clear_authentication(); select tests.authenticate_as(pg_temp.id('lead'));
select is((select count(*)::int from public.evaluation_results where cycle_id = pg_temp.id('cy')), 2,
  'the manager sees the team''s published results');                                                                 -- 24
select tests.clear_authentication();
select is((select count(*)::int from public.notifications n join public.employees e on e.user_id = n.user_id
            where n.type = 'evaluation_published' and e.tenant_id = pg_temp.id('t')), 2,
  'each person with a result is notified');                                                                           -- 25

select * from finish();
rollback;
