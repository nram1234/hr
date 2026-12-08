-- L-01 · Daily leave accrual (owner decisions L8-1, L8-2 — 8 Dec 2026).
--
-- A type with accrual.daily = true earns its yearly entitlement pro rata: entitlement × days employed this year
-- (Jan 1 or the hire date → today, inclusive) ÷ days in the year. Days per year, service tiers, carry-over cap and
-- expiry stay per-type settings (they differ by country). Types with daily = false keep the full grant on Jan 1.
--
-- accrual.monthly is replaced by accrual.daily (a monthly type becomes daily). Annual leave becomes daily.
-- Current-year balances of daily types are recalculated now; used / pending are never touched, so leave already
-- taken is kept. That can leave a balance below zero: allowed, but nothing new may be consumed from it
-- (the never-negative CHECK becomes a guard trigger that only blocks new consumption).

-- ── accrual.monthly → accrual.daily ──────────────────────────────────────────
update public.leave_types
   set accrual = (accrual - 'monthly') || jsonb_build_object('daily', coalesce((accrual ->> 'monthly')::boolean, false))
 where accrual ? 'monthly' or not accrual ? 'daily';
update public.leave_types
   set accrual = jsonb_set(accrual, '{daily}', 'true')
 where code = 'annual' and tracks_balance and not coalesce((accrual ->> 'daily')::boolean, false);
alter table public.leave_types
  alter column accrual set default '{"per_year": 0, "by_service_years": [], "daily": false}'::jsonb;

-- ── opening a year: daily types start at 0 (was: monthly) ──────────────────
create or replace function public.open_leave_year(p_tenant uuid, p_year int)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare n int;
begin
  insert into public.leave_balances (tenant_id, employee_id, leave_type_id, year, entitled, carried)
  select e.tenant_id, e.id, lt.id, p_year,
         case when coalesce((lt.accrual ->> 'daily')::boolean, false) then 0
              else public.leave_entitlement(lt, e.hired_at, p_year) end,
         case when lt.carry_over_max is null then 0
              else least(lt.carry_over_max, greatest(0, coalesce(prev.available, 0))) end
    from public.employees e
    join public.leave_types lt on lt.tenant_id = e.tenant_id and lt.active and lt.tracks_balance
    left join public.leave_balances prev on prev.employee_id = e.id and prev.leave_type_id = lt.id and prev.year = p_year - 1
   where e.tenant_id = p_tenant and e.status in ('active', 'invited')
  on conflict (employee_id, leave_type_id, year) do nothing;
  get diagnostics n = row_count;
  return n;
end;
$$;

-- ── what has accrued by a date ───────────────────────────────────────────────
-- entitlement × (days from max(Jan 1, hired_at) to min(p_on, Dec 31), inclusive) ÷ days in the year, 2 decimals.
-- No hire date → counted from Jan 1. Hired after p_on → 0. On Dec 31 a full-year employee has exactly the entitlement.
create or replace function public.leave_accrued(p_type public.leave_types, p_hired_at date, p_year int, p_on date)
returns numeric
language sql immutable
set search_path = ''
as $$
  with b as (
    select greatest(make_date(p_year, 1, 1), coalesce(p_hired_at, make_date(p_year, 1, 1))) as from_d,
           least(p_on, make_date(p_year, 12, 31)) as to_d,
           make_date(p_year, 12, 31) - make_date(p_year, 1, 1) + 1 as year_days
  )
  select case when b.to_d < b.from_d then 0::numeric
              else round(public.leave_entitlement(p_type, p_hired_at, p_year) * (b.to_d - b.from_d + 1) / b.year_days, 2)
         end
    from b
$$;

-- recalculates entitled of every daily-type balance of the year of p_on (creates missing rows first). Idempotent.
create or replace function public._accrue_daily(p_tenant uuid, p_on date)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_year int := extract(year from p_on)::int;
  n int;
begin
  perform public.open_leave_year(p_tenant, v_year);
  update public.leave_balances b
     set entitled = x.accrued
    from (select b2.id, public.leave_accrued(lt, e.hired_at, v_year, p_on) as accrued
            from public.leave_balances b2
            join public.leave_types lt on lt.id = b2.leave_type_id
            join public.employees e on e.id = b2.employee_id
           where b2.tenant_id = p_tenant and b2.year = v_year
             and coalesce((lt.accrual ->> 'daily')::boolean, false)
             and e.status in ('active', 'invited')) x
   where b.id = x.id and b.entitled is distinct from x.accrued;
  get diagnostics n = row_count;
  return n;
end;
$$;

-- daily job entry point: same as _accrue_daily, but the routine daily increments are not written to audit_log
-- (one row per employee per day would drown the log). HR edits and the one-off recalculation below are audited.
create or replace function public.accrue_daily(p_tenant uuid, p_on date)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare n int;
begin
  perform set_config('app.leave_accrual_job', 'on', true);
  n := public._accrue_daily(p_tenant, p_on);
  perform set_config('app.leave_accrual_job', 'off', true);
  return n;
end;
$$;

drop trigger leave_balances_audit on public.leave_balances;
create trigger leave_balances_audit after insert or update or delete on public.leave_balances
  for each row when (coalesce(current_setting('app.leave_accrual_job', true), 'off') <> 'on')
  execute function public.audit_row();

drop function public.accrue_month(uuid, int);

-- ── a balance may be below zero, but nothing new may be taken from it ────────
alter table public.leave_balances drop constraint leave_balances_never_negative;

create or replace function public.leave_balances_guard()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.entitled + new.carried + new.adjusted - new.used - new.pending < 0
     and (tg_op = 'INSERT'
          or new.used + new.pending > old.used + old.pending   -- more consumption (submit / approve moves are neutral)
          or new.adjusted < old.adjusted) then                -- HR taking days away
    raise exception 'insufficient_balance' using errcode = '22023';
  end if;
  return new;
end;
$$;
create trigger leave_balances_guard before insert or update on public.leave_balances
  for each row execute function public.leave_balances_guard();

-- ── daily jobs: accrue every local day instead of once a month ───────────────
create or replace function public.run_daily_jobs(p_now timestamptz default now())
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  t record;
  v_local date;
  v_res jsonb := '{}';
begin
  if public._job_once('purge_location', 'global', to_char(p_now at time zone 'UTC', 'YYYY-MM-DD')) then
    v_res := v_res || jsonb_build_object('purged', public.purge_location_data(p_now));
  end if;
  for t in select id, timezone from public.tenants where status in ('trial', 'active', 'past_due') loop
    v_local := (p_now at time zone t.timezone)::date;
    if public._job_once('usage_snapshot', t.id::text, v_local::text) then
      perform public.snapshot_usage(t.id, v_local);
    end if;
    if public._job_once('open_year', t.id::text, extract(year from v_local)::text) then
      perform public.open_leave_year(t.id, extract(year from v_local)::int);
    end if;
    if public._job_once('accrue_day', t.id::text, v_local::text) then
      perform public.accrue_daily(t.id, v_local);
    end if;
    perform public.expire_carried(t.id, v_local);
  end loop;
  return v_res;
end;
$$;

do $$
declare f text;
begin
  foreach f in array array['public.open_leave_year(uuid, int)', 'public.leave_accrued(public.leave_types, date, int, date)',
    'public._accrue_daily(uuid, date)', 'public.accrue_daily(uuid, date)', 'public.leave_balances_guard()',
    'public.run_daily_jobs(timestamptz)'] loop
    execute format('revoke execute on function %s from public, anon, authenticated', f);
  end loop;
end;
$$;

-- ── one-off: recalculate this year's daily balances as of each tenant's local today (audited) ─
do $$
declare t record;
begin
  for t in select id, timezone from public.tenants where status in ('trial', 'active', 'past_due') loop
    perform public._accrue_daily(t.id, (now() at time zone t.timezone)::date);
  end loop;
end;
$$;
