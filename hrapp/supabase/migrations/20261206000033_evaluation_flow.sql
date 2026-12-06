-- B-02 · Evaluation flow: open a cycle (weights snapshot, self + manager forms), advance stages, submit a form
-- with automatic scores (discipline from attendance, projects from approved timesheets), HR calibration,
-- publish → evaluation_results, cycle progress for the HR page. Visibility per S7-1 (TASKS.md).
--
-- Scoring: every criterion is scored 1..5. A group's score is the weighted mean of its criteria (weights inside
-- the group); its points are cycle_weight[group] × score / 5. Groups without any score (e.g. no project work in
-- the period) drop out and the remaining weights are scaled up to 100. Bands: ≥85 excellent, ≥70 good,
-- ≥60 fair, else needs_improvement.

-- calibration trail: the computed total before HR changed it, and who changed it
alter table public.evaluation_results
  add column calibrated_from numeric(5,2) check (calibrated_from is null or calibrated_from between 0 and 100),
  add column calibrated_by uuid,
  add constraint evaluation_results_calibrated_by_fkey foreign key (tenant_id, calibrated_by)
    references public.employees(tenant_id, id);

create or replace function public._eval_band(p_total numeric)
returns text
language sql immutable
set search_path = ''
as $$
  select case when p_total is null then null
              when p_total >= 85 then 'excellent' when p_total >= 70 then 'good'
              when p_total >= 60 then 'fair' else 'needs_improvement' end
$$;

-- Automatic scores {criterion_id: 1..5} for the tenant's active auto criteria in the groups that have data:
--   discipline = on-time days / (on-time + late + absent) in the period (≥95% → 5, ≥90 → 4, ≥80 → 3, ≥70 → 2, else 1)
--   projects   = approved timesheet hours / attended hours (≥80% → 5, ≥65 → 4, ≥50 → 3, ≥30 → 2, else 1),
--                only for employees who were on a project during the period.
create or replace function public._eval_auto_scores(p_employee uuid, p_from date, p_to date)
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_tenant uuid;
  v_ok int; v_bad int; v_absent int;
  v_worked numeric; v_approved numeric; v_on_project boolean;
  v_disc int; v_proj int;
begin
  select tenant_id into v_tenant from public.employees where id = p_employee;
  select count(*) filter (where status in ('present', 'remote', 'field', 'half_day')),
         count(*) filter (where status = 'late'),
         count(*) filter (where status = 'absent'),
         coalesce(sum(worked_minutes), 0) / 60.0
    into v_ok, v_bad, v_absent, v_worked
    from public.attendance_days
   where employee_id = p_employee and work_date between p_from and p_to;
  if v_ok + v_bad + v_absent > 0 then
    v_disc := case
      when v_ok::numeric / (v_ok + v_bad + v_absent) >= 0.95 then 5
      when v_ok::numeric / (v_ok + v_bad + v_absent) >= 0.90 then 4
      when v_ok::numeric / (v_ok + v_bad + v_absent) >= 0.80 then 3
      when v_ok::numeric / (v_ok + v_bad + v_absent) >= 0.70 then 2
      else 1 end;
  end if;

  select exists (select 1 from public.project_members m
                  where m.employee_id = p_employee
                    and (m.joined_on is null or m.joined_on <= p_to)
                    and (m.left_on is null or m.left_on >= p_from))
    into v_on_project;
  select coalesce(sum(minutes), 0) / 60.0 into v_approved
    from public.timesheet_entries
   where employee_id = p_employee and status = 'approved' and work_date between p_from and p_to;
  if v_on_project and v_worked > 0 then
    v_proj := case
      when v_approved / v_worked >= 0.80 then 5
      when v_approved / v_worked >= 0.65 then 4
      when v_approved / v_worked >= 0.50 then 3
      when v_approved / v_worked >= 0.30 then 2
      else 1 end;
  end if;

  return coalesce((
    select jsonb_object_agg(c.id::text, case c.criteria_group when 'discipline' then v_disc else v_proj end)
      from public.evaluation_criteria c
     where c.tenant_id = v_tenant and c.active and c.kind = 'auto'
       and ((c.criteria_group = 'discipline' and v_disc is not null)
            or (c.criteria_group = 'projects' and v_proj is not null))
  ), '{}'::jsonb);
end;
$$;

-- {total, breakdown:{group: points}} from merged scores {criterion_id: 1..5} and the cycle's group weights.
create or replace function public._eval_total(p_tenant uuid, p_weights jsonb, p_scores jsonb)
returns jsonb
language sql stable
security definer
set search_path = ''
as $$
  with s as (
    select c.criteria_group g, (p_scores ->> c.id::text)::numeric score, c.weight w
      from public.evaluation_criteria c
     where c.tenant_id = p_tenant and c.active and p_scores ? c.id::text
  ),
  grp as (
    select g,
           case when sum(w) > 0 then sum(score * w) / sum(w) else avg(score) end score,
           coalesce((p_weights ->> g)::numeric, 0) gw
      from s group by g
  ),
  tot as (select sum(gw) sw from grp where gw > 0)
  select case when (select sw from tot) is null then jsonb_build_object('total', null, 'breakdown', '{}'::jsonb)
         else jsonb_build_object(
           'total', round((select sum(gw * score / 5) from grp) * 100 / (select sw from tot), 2),
           'breakdown', (select jsonb_object_agg(g, round(gw * score / 5 * 100 / (select sw from tot), 1))
                           from grp where gw > 0))
         end
$$;

-- Upsert unpublished results from the submitted forms: the manager's form (project manager for project
-- cycles), or the self form for people without one. Calibrated rows are kept.
create or replace function public._eval_compute_results(p_cycle uuid)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_c public.evaluation_cycles;
  v_n int;
begin
  select * into v_c from public.evaluation_cycles where id = p_cycle;
  with src as (
    select distinct on (e.employee_id) e.employee_id, e.scores || e.auto_scores merged
      from public.evaluations e
     where e.cycle_id = p_cycle and e.status = 'submitted'
       and (e.kind = 'manager'
            or (e.kind = 'self' and not exists (select 1 from public.evaluations m
                                                 where m.cycle_id = p_cycle and m.employee_id = e.employee_id
                                                   and m.kind = 'manager')))
     order by e.employee_id, case e.kind when 'manager' then 0 else 1 end, e.submitted_at desc
  ),
  calc as (
    select src.employee_id, public._eval_total(v_c.tenant_id, v_c.weights, src.merged) r from src
  ),
  up as (
    insert into public.evaluation_results (tenant_id, cycle_id, employee_id, final_total, band, breakdown)
    select v_c.tenant_id, p_cycle, calc.employee_id, (calc.r ->> 'total')::numeric,
           public._eval_band((calc.r ->> 'total')::numeric), calc.r -> 'breakdown'
      from calc where calc.r ->> 'total' is not null
    on conflict (cycle_id, employee_id) do update
      set final_total = excluded.final_total, band = excluded.band, breakdown = excluded.breakdown
      where public.evaluation_results.calibrated_by is null and public.evaluation_results.published_at is null
    returning 1
  )
  select count(*) into v_n from up;
  return v_n;
end;
$$;

-- HR opens a cycle: weights snapshot from tenant settings, one self form per participant and one manager form
-- (direct manager; project manager for project cycles). Starts at the self stage.
create or replace function public.open_evaluation_cycle(
  p_type public.cycle_type, p_period_start date, p_period_end date,
  p_name text default null, p_deadlines jsonb default '{}'::jsonb, p_project uuid default null)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_tenant uuid := public.auth_tenant_id();
  v_cycle uuid;
  v_pm uuid;
  v_self int; v_mgr int;
begin
  if not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  if p_period_start is null or p_period_end is null or p_period_end < p_period_start then
    raise exception 'invalid_period' using errcode = '22023';
  end if;
  if p_type = 'project' then
    select manager_id into v_pm from public.projects where id = p_project and tenant_id = v_tenant;
    if not found then raise exception 'project_not_found' using errcode = '22023'; end if;
  end if;
  begin
    insert into public.evaluation_cycles (tenant_id, type, name, project_id, period_start, period_end, stage,
                                          weights, deadlines, opened_by)
    select v_tenant, p_type, nullif(btrim(p_name), ''), case when p_type = 'project' then p_project end,
           p_period_start, p_period_end, 'self',
           coalesce(t.settings -> 'evaluation_weights', '{"projects":40,"kpis":25,"discipline":20,"behavior":15}'),
           coalesce(p_deadlines, '{}'::jsonb), public.auth_employee_id()
      from public.tenants t where t.id = v_tenant
    returning id into v_cycle;
  exception when unique_violation then
    raise exception 'cycle_exists' using errcode = '22023';
  end;

  create temp table pg_temp._eval_people on commit drop as
  select e.id, case when p_type = 'project' then v_pm else e.manager_id end evaluator
    from public.employees e
   where e.tenant_id = v_tenant and e.status in ('active', 'invited')
     and (p_type <> 'project' or exists (
           select 1 from public.project_members m
            where m.project_id = p_project and m.employee_id = e.id
              and (m.joined_on is null or m.joined_on <= p_period_end)
              and (m.left_on is null or m.left_on >= p_period_start)));

  insert into public.evaluations (tenant_id, cycle_id, employee_id, evaluator_id, kind)
  select v_tenant, v_cycle, id, id, 'self' from pg_temp._eval_people;
  get diagnostics v_self = row_count;
  insert into public.evaluations (tenant_id, cycle_id, employee_id, evaluator_id, kind)
  select v_tenant, v_cycle, p.id, p.evaluator, 'manager'
    from pg_temp._eval_people p join public.employees m on m.id = p.evaluator
   where p.evaluator is not null and p.evaluator <> p.id and m.status in ('active', 'invited');
  get diagnostics v_mgr = row_count;
  drop table pg_temp._eval_people;
  return jsonb_build_object('cycle_id', v_cycle, 'self_forms', v_self, 'manager_forms', v_mgr);
end;
$$;

-- HR moves a cycle on: self → manager → calibration (computes draft results); published → closed.
-- calibration → published is publish_evaluation_cycle.
create or replace function public.advance_evaluation_cycle(p_cycle uuid)
returns public.cycle_stage
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_stage public.cycle_stage;
  v_next public.cycle_stage;
begin
  if not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  select stage into v_stage from public.evaluation_cycles
   where id = p_cycle and tenant_id = public.auth_tenant_id() for update;
  if not found then raise exception 'not_found' using errcode = '22023'; end if;
  v_next := case v_stage when 'open' then 'self' when 'self' then 'manager' when 'manager' then 'calibration'
                         when 'published' then 'closed' end;
  if v_next is null then raise exception 'invalid_stage' using errcode = '22023'; end if;
  update public.evaluation_cycles
     set stage = v_next, closed_at = case when v_next = 'closed' then now() else closed_at end
   where id = p_cycle;
  if v_next = 'calibration' then perform public._eval_compute_results(p_cycle); end if;
  return v_next;
end;
$$;

-- The evaluator submits a form: scores {criterion_id: 1..5} for every active manual criterion (auto criteria in
-- projects/discipline are computed; without data their group drops out). Self and manager forms are open during the self and manager stages.
create or replace function public.submit_evaluation(
  p_evaluation uuid, p_scores jsonb, p_notes text default null, p_development_plan text default null)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_e public.evaluations;
  v_c public.evaluation_cycles;
  v_auto jsonb;
  v_scores jsonb := coalesce(p_scores, '{}'::jsonb);
  v_key text;
  v_val jsonb;
  v_r jsonb;
begin
  select * into v_e from public.evaluations
   where id = p_evaluation and tenant_id = public.auth_tenant_id() for update;
  if not found or v_e.evaluator_id is distinct from public.auth_employee_id() then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  if v_e.status <> 'draft' then raise exception 'already_submitted' using errcode = '22023'; end if;
  select * into v_c from public.evaluation_cycles where id = v_e.cycle_id;
  if not (v_c.stage in ('self', 'manager') and v_e.kind in ('self', 'manager', 'peer')
          or v_c.stage = 'calibration' and v_e.kind = 'calibration') then
    raise exception 'stage_closed' using errcode = '22023';
  end if;
  if jsonb_typeof(v_scores) <> 'object' then raise exception 'invalid_scores' using errcode = '22023'; end if;

  v_auto := public._eval_auto_scores(v_e.employee_id, v_c.period_start, v_c.period_end);
  for v_key, v_val in select * from jsonb_each(v_scores) loop
    if not exists (select 1 from public.evaluation_criteria
                    where tenant_id = v_e.tenant_id and active and id::text = v_key)
       or jsonb_typeof(v_val) <> 'number' or v_val::numeric not in (1, 2, 3, 4, 5) then
      raise exception 'invalid_scores' using errcode = '22023';
    end if;
  end loop;
  if exists (select 1 from public.evaluation_criteria c
              where c.tenant_id = v_e.tenant_id and c.active
                and not (c.kind = 'auto' and c.criteria_group in ('projects', 'discipline'))  -- no data → group drops out
                and not (v_auto ? c.id::text) and not (v_scores ? c.id::text)) then
    raise exception 'scores_incomplete' using errcode = '22023';
  end if;
  v_scores := v_scores - array(select jsonb_object_keys(v_auto));
  v_r := public._eval_total(v_e.tenant_id, v_c.weights, v_scores || v_auto);

  update public.evaluations
     set scores = v_scores, auto_scores = v_auto, total = (v_r ->> 'total')::numeric,
         notes = nullif(btrim(p_notes), ''), development_plan = nullif(btrim(p_development_plan), ''),
         status = 'submitted', submitted_at = now()
   where id = p_evaluation;
  return jsonb_build_object('id', p_evaluation, 'total', (v_r ->> 'total')::numeric,
                            'breakdown', v_r -> 'breakdown', 'auto_scores', v_auto);
end;
$$;

-- HR sets a person's final total during calibration (keeps the computed total in calibrated_from).
create or replace function public.calibrate_result(
  p_cycle uuid, p_employee uuid, p_final_total numeric, p_note text default null)
returns public.evaluation_results
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_c public.evaluation_cycles;
  v_r public.evaluation_results;
begin
  if not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  select * into v_c from public.evaluation_cycles where id = p_cycle and tenant_id = public.auth_tenant_id();
  if not found then raise exception 'not_found' using errcode = '22023'; end if;
  if v_c.stage <> 'calibration' then raise exception 'invalid_stage' using errcode = '22023'; end if;
  if p_final_total is null or p_final_total < 0 or p_final_total > 100 then
    raise exception 'invalid_total' using errcode = '22023';
  end if;
  if not exists (select 1 from public.evaluations where cycle_id = p_cycle and employee_id = p_employee) then
    raise exception 'not_in_cycle' using errcode = '22023';
  end if;
  insert into public.evaluation_results (tenant_id, cycle_id, employee_id, final_total, band, manager_note,
                                         calibrated_by)
  values (v_c.tenant_id, p_cycle, p_employee, round(p_final_total, 2), public._eval_band(p_final_total),
          nullif(btrim(p_note), ''), public.auth_employee_id())
  on conflict (cycle_id, employee_id) do update
    set calibrated_from = coalesce(public.evaluation_results.calibrated_from, public.evaluation_results.final_total),
        final_total = excluded.final_total, band = excluded.band,
        manager_note = coalesce(excluded.manager_note, public.evaluation_results.manager_note),
        calibrated_by = excluded.calibrated_by
  returning * into v_r;
  return v_r;
end;
$$;

-- HR publishes: results computed for anyone still missing one, results + cycle stamped, people notified.
create or replace function public.publish_evaluation_cycle(p_cycle uuid)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_c public.evaluation_cycles;
  v_n int;
begin
  if not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  select * into v_c from public.evaluation_cycles
   where id = p_cycle and tenant_id = public.auth_tenant_id() for update;
  if not found then raise exception 'not_found' using errcode = '22023'; end if;
  if v_c.stage <> 'calibration' then raise exception 'invalid_stage' using errcode = '22023'; end if;
  perform public._eval_compute_results(p_cycle);
  update public.evaluation_results set published_at = now() where cycle_id = p_cycle and published_at is null;
  get diagnostics v_n = row_count;
  update public.evaluation_cycles set stage = 'published', published_at = now() where id = p_cycle;
  insert into public.notifications (tenant_id, user_id, type, title_ar, title_en, data)
  select v_c.tenant_id, e.user_id, 'evaluation_published', 'نتيجة تقييمك اتنشرت', 'Your evaluation result is published',
         jsonb_build_object('cycle_id', p_cycle)
    from public.evaluation_results r join public.employees e on e.id = r.employee_id
   where r.cycle_id = p_cycle and e.user_id is not null;
  return v_n;
end;
$$;

-- HR reminds evaluators who still have draft manager forms (optionally one manager). Returns managers notified.
create or replace function public.remind_evaluators(p_cycle uuid, p_manager uuid default null)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare v_n int;
begin
  if not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  if not exists (select 1 from public.evaluation_cycles where id = p_cycle and tenant_id = public.auth_tenant_id()
                   and stage in ('self', 'manager')) then
    raise exception 'invalid_stage' using errcode = '22023';
  end if;
  insert into public.notifications (tenant_id, user_id, type, title_ar, title_en, body_ar, body_en, data)
  select m.tenant_id, m.user_id, 'evaluation_reminder', 'فاضل تقييمات لفريقك', 'Your team''s evaluations are due',
         format('لسه %s تقييم مستنيين منك', x.n), format('%s evaluations are still waiting for you', x.n),
         jsonb_build_object('cycle_id', p_cycle)
    from (select evaluator_id, count(*) n from public.evaluations
           where cycle_id = p_cycle and kind = 'manager' and status = 'draft'
             and (p_manager is null or evaluator_id = p_manager)
           group by evaluator_id) x
    join public.employees m on m.id = x.evaluator_id
   where m.user_id is not null;
  get diagnostics v_n = row_count;
  return v_n;
end;
$$;

-- Cycle dashboard (HR / executive): stage, counts per form kind, score distribution, managers' progress.
create or replace function public.evaluation_cycle_progress(p_cycle uuid)
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_c public.evaluation_cycles;
  v_today date := public.tenant_local_date(public.auth_tenant_id());
  v_has_results boolean;
begin
  if not (public.is_hr() or public.has_role('executive')) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  select * into v_c from public.evaluation_cycles where id = p_cycle and tenant_id = public.auth_tenant_id();
  if not found then raise exception 'not_found' using errcode = '22023'; end if;
  v_has_results := exists (select 1 from public.evaluation_results where cycle_id = p_cycle);

  return jsonb_build_object(
    'cycle', jsonb_build_object('id', v_c.id, 'type', v_c.type, 'name', v_c.name, 'project_id', v_c.project_id,
                                'period_start', v_c.period_start, 'period_end', v_c.period_end, 'stage', v_c.stage,
                                'weights', v_c.weights, 'deadlines', v_c.deadlines, 'opened_at', v_c.opened_at,
                                'published_at', v_c.published_at),
    'participants', (select count(distinct employee_id) from public.evaluations where cycle_id = p_cycle),
    'self', (select jsonb_build_object('done', count(*) filter (where status = 'submitted'), 'total', count(*))
               from public.evaluations where cycle_id = p_cycle and kind = 'self'),
    'manager', (select jsonb_build_object('done', count(*) filter (where status = 'submitted'), 'total', count(*))
                  from public.evaluations where cycle_id = p_cycle and kind = 'manager'),
    'results', (select count(*) from public.evaluation_results where cycle_id = p_cycle),
    'source', case when v_has_results then 'results' else 'manager' end,
    'average', (select round(avg(x), 1) from (
                  select final_total x from public.evaluation_results where cycle_id = p_cycle and v_has_results
                  union all
                  select total from public.evaluations
                   where cycle_id = p_cycle and kind = 'manager' and status = 'submitted' and not v_has_results) a),
    'distribution', (
      with sc as (
        select final_total x from public.evaluation_results where cycle_id = p_cycle and v_has_results
        union all
        select total from public.evaluations
         where cycle_id = p_cycle and kind = 'manager' and status = 'submitted' and total is not null
           and not v_has_results
      )
      select jsonb_agg(jsonb_build_object('range', b.r, 'count', (select count(*) from sc where x >= b.lo and x < b.hi))
                       order by b.lo)
        from (values ('<60', 0, 60), ('60-69', 60, 70), ('70-79', 70, 80), ('80-89', 80, 90), ('90+', 90, 1000)) b(r, lo, hi)),
    'managers', coalesce((
      select jsonb_agg(jsonb_build_object(
               'manager_id', m.id, 'name_ar', m.full_name_ar, 'name_en', m.full_name_en,
               'department_ar', d.name_ar, 'department_en', d.name_en,
               'team', x.team, 'done', x.done, 'average', x.avg,
               'overdue', v_c.stage in ('self', 'manager') and x.done < x.team
                          and (v_c.deadlines ->> 'manager') is not null
                          and (v_c.deadlines ->> 'manager')::date < v_today)
             order by x.done::numeric / x.team, m.full_name_ar)
        from (select evaluator_id, count(*)::int team, count(*) filter (where status = 'submitted')::int done,
                     round(avg(total) filter (where status = 'submitted'), 1) avg
                from public.evaluations where cycle_id = p_cycle and kind = 'manager'
               group by evaluator_id) x
        join public.employees m on m.id = x.evaluator_id
        left join public.departments d on d.id = m.department_id), '[]'::jsonb)
  );
end;
$$;

-- People in a cycle for the calibration table (HR / executive).
create or replace function public.evaluation_cycle_people(p_cycle uuid)
returns table (employee_id uuid, full_name_ar text, full_name_en text, department_ar text, department_en text,
               manager_name_ar text, manager_name_en text, self_total numeric, manager_total numeric,
               final_total numeric, calibrated_from numeric, band text, published boolean)
language plpgsql stable
security definer
set search_path = ''
as $$
begin
  if not (public.is_hr() or public.has_role('executive')) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  return query
  select e.id, e.full_name_ar, e.full_name_en, d.name_ar, d.name_en, ev.full_name_ar, ev.full_name_en,
         (select s.total from public.evaluations s where s.cycle_id = p_cycle and s.employee_id = e.id
            and s.kind = 'self' and s.status = 'submitted'),
         mf.total, r.final_total, r.calibrated_from, r.band, r.published_at is not null
    from (select distinct ee.employee_id from public.evaluations ee
           join public.evaluation_cycles c on c.id = ee.cycle_id
          where ee.cycle_id = p_cycle and c.tenant_id = public.auth_tenant_id()) p
    join public.employees e on e.id = p.employee_id
    left join public.departments d on d.id = e.department_id
    left join public.evaluations mf on mf.cycle_id = p_cycle and mf.employee_id = e.id and mf.kind = 'manager'
                                   and mf.status = 'submitted'
    left join public.employees ev on ev.id = (select x.evaluator_id from public.evaluations x
                                               where x.cycle_id = p_cycle and x.employee_id = e.id
                                                 and x.kind = 'manager' limit 1)
    left join public.evaluation_results r on r.cycle_id = p_cycle and r.employee_id = e.id
   order by coalesce(r.final_total, mf.total) desc nulls last, e.full_name_ar;
end;
$$;

revoke execute on function public._eval_band(numeric) from public, anon, authenticated;
revoke execute on function public._eval_auto_scores(uuid, date, date) from public, anon, authenticated;
revoke execute on function public._eval_total(uuid, jsonb, jsonb) from public, anon, authenticated;
revoke execute on function public._eval_compute_results(uuid) from public, anon, authenticated;
do $$
declare f text;
begin
  foreach f in array array[
    'public.open_evaluation_cycle(public.cycle_type, date, date, text, jsonb, uuid)',
    'public.advance_evaluation_cycle(uuid)',
    'public.submit_evaluation(uuid, jsonb, text, text)',
    'public.calibrate_result(uuid, uuid, numeric, text)',
    'public.publish_evaluation_cycle(uuid)',
    'public.remind_evaluators(uuid, uuid)',
    'public.evaluation_cycle_progress(uuid)',
    'public.evaluation_cycle_people(uuid)'
  ] loop
    execute format('revoke execute on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated', f);
  end loop;
end;
$$;
