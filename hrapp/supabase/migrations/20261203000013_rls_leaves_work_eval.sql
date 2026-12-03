-- A-14 · RLS for leaves, work (projects/timesheets/daily reports) and evaluations.

-- helper: is the caller the project manager of this project?
create or replace function public.is_project_manager_of(target_project_id uuid)
returns boolean
language sql stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.projects p
    where p.id = target_project_id
      and p.manager_id = public.auth_employee_id()
      and p.tenant_id = public.auth_tenant_id()
  )
$$;
revoke execute on function public.is_project_manager_of(uuid) from public, anon;
grant execute on function public.is_project_manager_of(uuid) to authenticated;

-- ════════════════════════════ LEAVES ════════════════════════════
create policy leave_types_select on public.leave_types for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy leave_types_write on public.leave_types for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

create policy holidays_select on public.holidays for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy holidays_write on public.holidays for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

create policy leave_balances_select on public.leave_balances for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)));
-- HR creates balances and adjusts entitled/carried/adjusted (audited, A-16); used/pending only via leave RPCs
create policy leave_balances_insert on public.leave_balances for insert to authenticated
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));
create policy leave_balances_update on public.leave_balances for update to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));
revoke insert, update, delete on public.leave_balances from authenticated, anon;
grant insert (tenant_id, employee_id, leave_type_id, year, entitled, carried, adjusted) on public.leave_balances to authenticated;
grant update (entitled, carried, adjusted) on public.leave_balances to authenticated;

create policy leave_requests_select on public.leave_requests for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)));
revoke insert, update, delete on public.leave_requests from authenticated, anon;   -- submit/decide/cancel RPCs (A-22)

-- team calendar: who is off when, no reason/attachment; caller's tenant only
create view public.leave_calendar
with (security_barrier = true)
as
select r.id, r.tenant_id, r.employee_id, r.leave_type_id, r.start_date, r.end_date, r.half_day, r.status,
       e.department_id, e.manager_id
from public.leave_requests r
join public.employees e on e.id = r.employee_id
where r.tenant_id = public.auth_tenant_id()
  and r.status in ('pending_manager', 'pending_hr', 'approved');
revoke all on public.leave_calendar from anon, public;
grant select on public.leave_calendar to authenticated;

-- ════════════════════════════ WORK ════════════════════════════
create policy projects_select on public.projects for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy projects_insert on public.projects for insert to authenticated
  with check (tenant_id = (select public.auth_tenant_id())
              and ((select public.is_hr()) or (select public.has_role('project_manager'))));
create policy projects_update on public.projects for update to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and ((select public.is_hr()) or manager_id = (select public.auth_employee_id())))
  with check (tenant_id = (select public.auth_tenant_id()));
create policy projects_delete on public.projects for delete to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

create policy project_members_select on public.project_members for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy project_members_write on public.project_members for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and ((select public.is_hr()) or public.is_project_manager_of(project_id)))
  with check (tenant_id = (select public.auth_tenant_id()) and ((select public.is_hr()) or public.is_project_manager_of(project_id)));

create policy tasks_select on public.tasks for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy tasks_write on public.tasks for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and ((select public.is_hr()) or public.is_project_manager_of(project_id)))
  with check (tenant_id = (select public.auth_tenant_id()) and ((select public.is_hr()) or public.is_project_manager_of(project_id)));

create policy timesheet_entries_select on public.timesheet_entries for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)
              or public.is_project_manager_of(project_id)));
-- employee manages own draft/submitted entries; review (approve/reject) via RPC (Phase 2)
create policy timesheet_entries_own_insert on public.timesheet_entries for insert to authenticated
  with check (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id())
              and status in ('draft', 'submitted'));
create policy timesheet_entries_own_update on public.timesheet_entries for update to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id())
         and status in ('draft', 'rejected'))
  with check (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id())
              and status in ('draft', 'submitted'));
create policy timesheet_entries_own_delete on public.timesheet_entries for delete to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id()) and status = 'draft');
revoke update on public.timesheet_entries from authenticated;
grant update (project_id, task_id, work_date, minutes, source, started_at, ended_at, note, status) on public.timesheet_entries to authenticated;

create policy daily_reports_select on public.daily_reports for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (employee_id = (select public.auth_employee_id()) or (select public.is_hr())
              or (select public.has_role('executive')) or public.is_manager_of(employee_id)));
create policy daily_reports_own_insert on public.daily_reports for insert to authenticated
  with check (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id()));
create policy daily_reports_own_update on public.daily_reports for update to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id()))
  with check (tenant_id = (select public.auth_tenant_id()) and employee_id = (select public.auth_employee_id()));
revoke delete on public.daily_reports from authenticated, anon;

-- ════════════════════════════ EVALUATIONS ════════════════════════════
create policy evaluation_criteria_select on public.evaluation_criteria for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy evaluation_criteria_write on public.evaluation_criteria for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

create policy evaluation_cycles_select on public.evaluation_cycles for select to authenticated
  using (tenant_id = (select public.auth_tenant_id()));
create policy evaluation_cycles_write on public.evaluation_cycles for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));

-- evaluations: evaluator sees own forms; manager sees reports' forms; HR all.
-- The evaluated employee does NOT see the manager's form directly — only the published result.
create policy evaluations_select on public.evaluations for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and (evaluator_id = (select public.auth_employee_id()) or (select public.is_hr())
              or public.is_manager_of(employee_id)));
create policy evaluations_evaluator_insert on public.evaluations for insert to authenticated
  with check (tenant_id = (select public.auth_tenant_id()) and evaluator_id = (select public.auth_employee_id())
              and ((kind = 'self' and employee_id = (select public.auth_employee_id()))
                   or (kind = 'manager' and public.is_manager_of(employee_id))
                   or (kind = 'peer' and employee_id <> (select public.auth_employee_id()))
                   or (kind = 'calibration' and (select public.is_hr()))));
create policy evaluations_evaluator_update on public.evaluations for update to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and evaluator_id = (select public.auth_employee_id()) and status = 'draft')
  with check (tenant_id = (select public.auth_tenant_id()) and evaluator_id = (select public.auth_employee_id()));
create policy evaluations_hr_write on public.evaluations for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));
revoke update on public.evaluations from authenticated;
grant update (scores, total, notes, development_plan, status, submitted_at) on public.evaluations to authenticated;
-- auto_scores are written only by compute_auto_scores (security definer)

create policy evaluation_results_select on public.evaluation_results for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and ((select public.is_hr()) or (select public.has_role('executive'))
              or (published_at is not null
                  and (employee_id = (select public.auth_employee_id()) or public.is_manager_of(employee_id)))));
create policy evaluation_results_write on public.evaluation_results for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));
