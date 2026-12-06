-- B-03 · Salaries: compensation history, monthly payroll runs and payslips. Not a full payroll engine (no tax /
-- social insurance) — gross, overtime, attendance/leave deductions, HR adjustments, net.
-- Visibility (S7-1): HR / company admin read and manage everything; an employee reads their own compensation
-- and their own payslips once the run is published; executive reads department totals only (RPC); managers,
-- project managers and super admin read no pay.
--
-- Rules (tenants.settings.payroll overrides the defaults):
--   daily rate = gross / day_divisor (30); hourly = daily / hours_per_day (8)
--   overtime pay = overtime hours × hourly × overtime_rate (1.5)
--   absence     = absent days × daily × absence_rate (1)
--   lateness    = late hours × hourly × late_rate (1)
--   unpaid leave = approved unpaid-leave working days in the month × daily
--   someone hired during the month gets base + allowances pro-rated by calendar days.

-- ── tables ──────────────────────────────────────────────────────────────────
create table public.employee_compensation (
  id                  uuid primary key default gen_random_uuid(),
  tenant_id           uuid not null references public.tenants(id) on delete cascade,
  employee_id         uuid not null,
  effective_from      date not null,
  base_salary         numeric(12,2) not null check (base_salary >= 0),
  housing_allowance   numeric(12,2) not null default 0 check (housing_allowance >= 0),
  transport_allowance numeric(12,2) not null default 0 check (transport_allowance >= 0),
  other_allowance     numeric(12,2) not null default 0 check (other_allowance >= 0),
  currency            text not null default 'EGP' check (currency ~ '^[A-Z]{3}$'),
  note                text,
  created_by          uuid,
  created_at          timestamptz not null default now(),
  updated_at          timestamptz not null default now(),
  unique (tenant_id, id),
  unique (employee_id, effective_from),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, created_by)  references public.employees(tenant_id, id)
);
create index employee_compensation_tenant_idx on public.employee_compensation(tenant_id);
create index employee_compensation_employee_idx on public.employee_compensation(employee_id, effective_from desc);
create trigger employee_compensation_updated_at before update on public.employee_compensation
  for each row execute function public.set_updated_at();

create table public.payroll_runs (
  id           uuid primary key default gen_random_uuid(),
  tenant_id    uuid not null references public.tenants(id) on delete cascade,
  period_month date not null check (extract(day from period_month) = 1),
  status       text not null default 'draft' check (status in ('draft', 'approved', 'published')),
  currency     text not null default 'EGP',
  generated_by uuid,
  generated_at timestamptz not null default now(),
  approved_by  uuid,
  approved_at  timestamptz,
  published_by uuid,
  published_at timestamptz,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now(),
  unique (tenant_id, id),
  unique (tenant_id, period_month),
  foreign key (tenant_id, generated_by) references public.employees(tenant_id, id),
  foreign key (tenant_id, approved_by)  references public.employees(tenant_id, id),
  foreign key (tenant_id, published_by) references public.employees(tenant_id, id)
);
create trigger payroll_runs_updated_at before update on public.payroll_runs
  for each row execute function public.set_updated_at();

create table public.payslips (
  id                     uuid primary key default gen_random_uuid(),
  tenant_id              uuid not null references public.tenants(id) on delete cascade,
  run_id                 uuid not null,
  employee_id            uuid not null,
  department_id          uuid,                                   -- snapshot at generation
  currency               text not null default 'EGP',
  base_salary            numeric(12,2) not null default 0,
  allowances             numeric(12,2) not null default 0,
  gross                  numeric(12,2) not null default 0,       -- base + allowances (pro-rated)
  overtime_minutes       int not null default 0,
  overtime_pay           numeric(12,2) not null default 0,
  absent_days            numeric(5,1) not null default 0,
  absence_deduction      numeric(12,2) not null default 0,
  late_minutes           int not null default 0,
  late_deduction         numeric(12,2) not null default 0,
  unpaid_leave_days      numeric(5,1) not null default 0,
  unpaid_leave_deduction numeric(12,2) not null default 0,
  adjustments            numeric(12,2) not null default 0,       -- ± by HR
  adjustment_note        text,
  net                    numeric(12,2) not null default 0,
  created_at             timestamptz not null default now(),
  updated_at             timestamptz not null default now(),
  unique (tenant_id, id),
  unique (run_id, employee_id),
  foreign key (tenant_id, run_id)      references public.payroll_runs(tenant_id, id) on delete cascade,
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade
);
create index payslips_tenant_idx on public.payslips(tenant_id);
create index payslips_employee_idx on public.payslips(employee_id);
create trigger payslips_updated_at before update on public.payslips
  for each row execute function public.set_updated_at();

-- ── RLS ─────────────────────────────────────────────────────────────────────
alter table public.employee_compensation enable row level security;
alter table public.payroll_runs          enable row level security;
alter table public.payslips              enable row level security;

create policy employee_compensation_select on public.employee_compensation for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and ((select public.is_hr()) or employee_id = (select public.auth_employee_id())));
create policy employee_compensation_hr_write on public.employee_compensation for all to authenticated
  using (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (tenant_id = (select public.auth_tenant_id()) and (select public.is_hr()));
revoke all on public.employee_compensation from anon;
revoke insert, update, delete on public.employee_compensation from authenticated;
grant insert (tenant_id, employee_id, effective_from, base_salary, housing_allowance, transport_allowance,
              other_allowance, currency, note, created_by) on public.employee_compensation to authenticated;
grant update (effective_from, base_salary, housing_allowance, transport_allowance, other_allowance, currency, note)
  on public.employee_compensation to authenticated;
grant delete on public.employee_compensation to authenticated;

-- runs carry no amounts: HR all; executive all (status only); employees published runs (period of their payslip)
create policy payroll_runs_select on public.payroll_runs for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and ((select public.is_hr()) or (select public.has_role('executive')) or status = 'published'));
revoke all on public.payroll_runs from anon;
revoke insert, update, delete on public.payroll_runs from authenticated;          -- RPCs only

create policy payslips_select on public.payslips for select to authenticated
  using (tenant_id = (select public.auth_tenant_id())
         and ((select public.is_hr())
              or (employee_id = (select public.auth_employee_id())
                  and exists (select 1 from public.payroll_runs r where r.id = run_id and r.status = 'published'))));
revoke all on public.payslips from anon;
revoke insert, update, delete on public.payslips from authenticated;              -- RPCs only

create trigger employee_compensation_audit after insert or update or delete on public.employee_compensation
  for each row execute function public.audit_row();
create trigger payroll_runs_audit after insert or update or delete on public.payroll_runs
  for each row execute function public.audit_row();

-- ── helpers ─────────────────────────────────────────────────────────────────
create or replace function public._payroll_settings(p_tenant uuid)
returns jsonb
language sql stable
security definer
set search_path = ''
as $$
  select '{"day_divisor":30,"hours_per_day":8,"overtime_rate":1.5,"absence_rate":1,"late_rate":1,"currency":"EGP"}'::jsonb
         || coalesce((select settings -> 'payroll' from public.tenants where id = p_tenant), '{}'::jsonb)
$$;

create or replace function public._payslip_net(p public.payslips)
returns numeric
language sql immutable
set search_path = ''
as $$
  select round(p.gross + p.overtime_pay - p.absence_deduction - p.late_deduction - p.unpaid_leave_deduction
               + p.adjustments, 2)
$$;

-- ── RPCs ────────────────────────────────────────────────────────────────────
-- HR generates (or regenerates while draft) the run of the month containing p_month. Adjustments are kept.
create or replace function public.generate_payroll_run(p_month date)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_tenant uuid := public.auth_tenant_id();
  v_from date := date_trunc('month', p_month)::date;
  v_to date := (date_trunc('month', p_month) + interval '1 month - 1 day')::date;
  v_days int;
  v_cfg jsonb;
  v_run public.payroll_runs;
  v_n int;
  v_missing uuid[];
begin
  if not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  if p_month is null then raise exception 'invalid_month' using errcode = '22023'; end if;
  v_days := v_to - v_from + 1;
  v_cfg := public._payroll_settings(v_tenant);

  select * into v_run from public.payroll_runs where tenant_id = v_tenant and period_month = v_from for update;
  if found and v_run.status <> 'draft' then raise exception 'run_locked' using errcode = '22023'; end if;
  if not found then
    insert into public.payroll_runs (tenant_id, period_month, currency, generated_by)
    values (v_tenant, v_from, v_cfg ->> 'currency', public.auth_employee_id())
    returning * into v_run;
  else
    update public.payroll_runs set generated_at = now(), generated_by = public.auth_employee_id()
     where id = v_run.id returning * into v_run;
  end if;

  with emp as (
    select e.id, e.department_id, e.hired_at
      from public.employees e
     where e.tenant_id = v_tenant and e.status in ('active', 'invited')
       and (e.hired_at is null or e.hired_at <= v_to)
  ),
  comp as (
    select distinct on (c.employee_id) c.*
      from public.employee_compensation c join emp on emp.id = c.employee_id
     where c.effective_from <= v_to
     order by c.employee_id, c.effective_from desc
  ),
  att as (
    select d.employee_id,
           count(*) filter (where d.status = 'absent') absent_days,
           coalesce(sum(d.late_minutes), 0)::int late_minutes,
           coalesce(sum(d.overtime_minutes), 0)::int overtime_minutes
      from public.attendance_days d join emp on emp.id = d.employee_id
     where d.work_date between v_from and v_to
     group by d.employee_id
  ),
  unpaid as (
    select r.employee_id,
           sum(r.working_days * ((least(r.end_date, v_to) - greatest(r.start_date, v_from) + 1)::numeric
                                 / (r.end_date - r.start_date + 1))) days
      from public.leave_requests r join public.leave_types t on t.id = r.leave_type_id and not t.paid
      join emp on emp.id = r.employee_id
     where r.status = 'approved' and r.start_date <= v_to and r.end_date >= v_from
     group by r.employee_id
  ),
  calc as (
    select comp.employee_id, emp.department_id, comp.currency,
           round(comp.base_salary * f.k, 2) base,
           round((comp.housing_allowance + comp.transport_allowance + comp.other_allowance) * f.k, 2) allow,
           round((comp.base_salary + comp.housing_allowance + comp.transport_allowance + comp.other_allowance) * f.k, 2) gross,
           (comp.base_salary + comp.housing_allowance + comp.transport_allowance + comp.other_allowance)
             / (v_cfg ->> 'day_divisor')::numeric daily,
           coalesce(att.absent_days, 0) absent_days, coalesce(att.late_minutes, 0) late_minutes,
           coalesce(att.overtime_minutes, 0) overtime_minutes, round(coalesce(unpaid.days, 0), 1) unpaid_days
      from comp join emp on emp.id = comp.employee_id
      left join att on att.employee_id = comp.employee_id
      left join unpaid on unpaid.employee_id = comp.employee_id
      cross join lateral (select case when emp.hired_at > v_from
                                      then (v_to - emp.hired_at + 1)::numeric / v_days else 1 end k) f
  ),
  up as (
    insert into public.payslips as p (tenant_id, run_id, employee_id, department_id, currency, base_salary, allowances,
                                 gross, overtime_minutes, overtime_pay, absent_days, absence_deduction, late_minutes,
                                 late_deduction, unpaid_leave_days, unpaid_leave_deduction)
    select v_tenant, v_run.id, c.employee_id, c.department_id, c.currency, c.base, c.allow, c.gross,
           c.overtime_minutes,
           round(c.overtime_minutes / 60.0 * c.daily / (v_cfg ->> 'hours_per_day')::numeric
                 * (v_cfg ->> 'overtime_rate')::numeric, 2),
           c.absent_days, round(c.absent_days * c.daily * (v_cfg ->> 'absence_rate')::numeric, 2),
           c.late_minutes,
           round(c.late_minutes / 60.0 * c.daily / (v_cfg ->> 'hours_per_day')::numeric
                 * (v_cfg ->> 'late_rate')::numeric, 2),
           c.unpaid_days, round(c.unpaid_days * c.daily, 2)
      from calc c
    on conflict (run_id, employee_id) do update
      set department_id = excluded.department_id, currency = excluded.currency,
          base_salary = excluded.base_salary, allowances = excluded.allowances, gross = excluded.gross,
          overtime_minutes = excluded.overtime_minutes, overtime_pay = excluded.overtime_pay,
          absent_days = excluded.absent_days, absence_deduction = excluded.absence_deduction,
          late_minutes = excluded.late_minutes, late_deduction = excluded.late_deduction,
          unpaid_leave_days = excluded.unpaid_leave_days, unpaid_leave_deduction = excluded.unpaid_leave_deduction
    returning p.employee_id
  )
  select count(*) into v_n from up;

  -- people who left the run (no compensation any more / terminated) are removed from a draft
  delete from public.payslips p
   where p.run_id = v_run.id
     and not exists (select 1 from public.employees e
                      where e.id = p.employee_id and e.status in ('active', 'invited')
                        and exists (select 1 from public.employee_compensation c
                                     where c.employee_id = e.id and c.effective_from <= v_to));
  update public.payslips p set net = public._payslip_net(p) where p.run_id = v_run.id;

  select coalesce(array_agg(e.id order by e.full_name_ar), '{}') into v_missing
    from public.employees e
   where e.tenant_id = v_tenant and e.status in ('active', 'invited') and (e.hired_at is null or e.hired_at <= v_to)
     and not exists (select 1 from public.employee_compensation c where c.employee_id = e.id and c.effective_from <= v_to);
  return jsonb_build_object('run_id', v_run.id, 'payslips', v_n, 'missing_compensation', to_jsonb(v_missing));
end;
$$;

-- HR adds a ± adjustment to a draft payslip (note required unless it's 0).
create or replace function public.adjust_payslip(p_payslip uuid, p_amount numeric, p_note text default null)
returns public.payslips
language plpgsql
security definer
set search_path = ''
as $$
declare v_p public.payslips;
begin
  if not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  select p.* into v_p from public.payslips p join public.payroll_runs r on r.id = p.run_id
   where p.id = p_payslip and p.tenant_id = public.auth_tenant_id() and r.status = 'draft' for update of p;
  if not found then raise exception 'run_locked' using errcode = '22023'; end if;
  if p_amount is null then raise exception 'invalid_amount' using errcode = '22023'; end if;
  if p_amount <> 0 and coalesce(btrim(p_note), '') = '' then raise exception 'note_required' using errcode = '22023'; end if;
  v_p.adjustments := round(p_amount, 2);
  v_p.adjustment_note := case when p_amount = 0 then null else btrim(p_note) end;
  v_p.net := public._payslip_net(v_p);
  update public.payslips set adjustments = v_p.adjustments, adjustment_note = v_p.adjustment_note, net = v_p.net
   where id = p_payslip returning * into v_p;
  return v_p;
end;
$$;

-- HR moves a run: draft → approved (approve), approved → draft (reopen), approved → published (publish; notifies).
create or replace function public.set_payroll_run_status(p_run uuid, p_status text)
returns public.payroll_runs
language plpgsql
security definer
set search_path = ''
as $$
declare v_r public.payroll_runs;
begin
  if not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  select * into v_r from public.payroll_runs where id = p_run and tenant_id = public.auth_tenant_id() for update;
  if not found then raise exception 'not_found' using errcode = '22023'; end if;
  if not ((v_r.status = 'draft' and p_status = 'approved') or (v_r.status = 'approved' and p_status in ('draft', 'published'))) then
    raise exception 'invalid_status' using errcode = '22023';
  end if;
  if p_status = 'approved' and not exists (select 1 from public.payslips where run_id = p_run) then
    raise exception 'empty_run' using errcode = '22023';
  end if;
  update public.payroll_runs
     set status = p_status,
         approved_by = case when p_status = 'approved' then public.auth_employee_id() when p_status = 'draft' then null else approved_by end,
         approved_at = case when p_status = 'approved' then now() when p_status = 'draft' then null else approved_at end,
         published_by = case when p_status = 'published' then public.auth_employee_id() else published_by end,
         published_at = case when p_status = 'published' then now() else published_at end
   where id = p_run returning * into v_r;
  if p_status = 'published' then
    insert into public.notifications (tenant_id, user_id, type, title_ar, title_en, data)
    select v_r.tenant_id, e.user_id, 'payslip_published', 'قسيمة مرتبك اتنشرت', 'Your payslip is published',
           jsonb_build_object('run_id', v_r.id, 'period_month', v_r.period_month)
      from public.payslips p join public.employees e on e.id = p.employee_id
     where p.run_id = p_run and e.user_id is not null;
  end if;
  return v_r;
end;
$$;

-- Department totals of the month's run (HR any status; executive approved/published only). No per-person pay.
create or replace function public.payroll_department_totals(p_month date)
returns table (department_id uuid, name_ar text, name_en text, employees int, gross numeric, overtime_pay numeric,
               deductions numeric, adjustments numeric, net numeric, run_status text, currency text)
language plpgsql stable
security definer
set search_path = ''
as $$
declare v_r public.payroll_runs;
begin
  if not (public.is_hr() or public.has_role('executive')) then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  select * into v_r from public.payroll_runs
   where tenant_id = public.auth_tenant_id() and period_month = date_trunc('month', p_month)::date;
  if not found or (not public.is_hr() and v_r.status = 'draft') then return; end if;
  return query
  select p.department_id, d.name_ar, d.name_en, count(*)::int, sum(p.gross), sum(p.overtime_pay),
         sum(p.absence_deduction + p.late_deduction + p.unpaid_leave_deduction), sum(p.adjustments), sum(p.net),
         v_r.status, v_r.currency
    from public.payslips p left join public.departments d on d.id = p.department_id
   where p.run_id = v_r.id
   group by p.department_id, d.name_ar, d.name_en
   order by sum(p.net) desc;
end;
$$;

revoke execute on function public._payroll_settings(uuid) from public, anon, authenticated;
revoke execute on function public._payslip_net(public.payslips) from public, anon, authenticated;
do $$
declare f text;
begin
  foreach f in array array[
    'public.generate_payroll_run(date)',
    'public.adjust_payslip(uuid, numeric, text)',
    'public.set_payroll_run_status(uuid, text)',
    'public.payroll_department_totals(date)'
  ] loop
    execute format('revoke execute on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated', f);
  end loop;
end;
$$;
