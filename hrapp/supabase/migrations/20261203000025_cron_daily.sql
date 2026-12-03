-- A-29 · Daily jobs: location retention purge, usage snapshots, leave year opening, monthly accrual, carry-over expiry.
-- Runs hourly; each step runs once per tenant per local period thanks to job_runs.

create table public.job_runs (
  job    text not null,
  scope  text not null,        -- tenant id (text) or 'global'
  period text not null,        -- e.g. 2026-12-03 or 2026-12 or 2027
  ran_at timestamptz not null default now(),
  primary key (job, scope, period)
);
alter table public.job_runs enable row level security;   -- no policies: internal only

create or replace function public._job_once(p_job text, p_scope text, p_period text)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.job_runs (job, scope, period) values (p_job, p_scope, p_period);
  return true;
exception when unique_violation then
  return false;
end;
$$;

-- raw coordinates older than the tenant's retention are nulled; distance/site/result stay
create or replace function public.purge_location_data(p_now timestamptz default now())
returns int
language sql
security definer
set search_path = ''
as $$
  with u as (
    update public.attendance_events ev set position = null
      from public.tenants t
     where t.id = ev.tenant_id and ev.position is not null
       and ev.server_time < p_now - make_interval(days => coalesce((t.settings ->> 'location_retention_days')::int, 90))
    returning 1)
  select count(*)::int from u
$$;

create or replace function public.snapshot_usage(p_tenant uuid, p_date date)
returns void
language sql
security definer
set search_path = ''
as $$
  insert into public.usage_snapshots (tenant_id, snapshot_date, employee_count, active_employee_count)
  select p_tenant, p_date,
         count(*) filter (where status in ('active', 'invited')),
         count(*) filter (where status = 'active')
    from public.employees where tenant_id = p_tenant
  on conflict (tenant_id, snapshot_date) do update
    set employee_count = excluded.employee_count, active_employee_count = excluded.active_employee_count
$$;

-- yearly entitlement: by_service_years [{years, days}] (largest tier reached on Jan 1) else per_year
create or replace function public.leave_entitlement(p_type public.leave_types, p_hired_at date, p_year int)
returns numeric
language sql immutable
set search_path = ''
as $$
  select coalesce(
    (select (tier ->> 'days')::numeric
       from jsonb_array_elements(coalesce(p_type.accrual -> 'by_service_years', '[]')) tier
      where p_hired_at is not null
        and extract(year from age(make_date(p_year, 1, 1), p_hired_at)) >= (tier ->> 'years')::numeric
      order by (tier ->> 'years')::numeric desc limit 1),
    (p_type.accrual ->> 'per_year')::numeric, 0)
$$;

-- create balances for a year (yearly types get the full entitlement, monthly types start at 0) + carry-over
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
         case when coalesce((lt.accrual ->> 'monthly')::boolean, false) then 0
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

-- monthly accrual (types with accrual.monthly = true): +entitlement/12
create or replace function public.accrue_month(p_tenant uuid, p_year int)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare n int;
begin
  perform public.open_leave_year(p_tenant, p_year);
  update public.leave_balances b
     set entitled = b.entitled + round(public.leave_entitlement(lt, e.hired_at, p_year) / 12, 2)
    from public.leave_types lt, public.employees e
   where b.tenant_id = p_tenant and b.year = p_year and lt.id = b.leave_type_id and e.id = b.employee_id
     and coalesce((lt.accrual ->> 'monthly')::boolean, false) and e.status = 'active';
  get diagnostics n = row_count;
  return n;
end;
$$;

-- carried days expire expires_after_months after Jan 1; days already consumed are kept
create or replace function public.expire_carried(p_tenant uuid, p_local_date date)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare n int;
begin
  update public.leave_balances b
     set carried = least(b.carried, greatest(0, b.used + b.pending - b.entitled - b.adjusted))
    from public.leave_types lt
   where b.tenant_id = p_tenant and lt.id = b.leave_type_id and lt.expires_after_months is not null
     and b.carried > 0 and b.year = extract(year from p_local_date)::int
     and p_local_date >= (make_date(b.year, 1, 1) + make_interval(months => lt.expires_after_months))::date
     and b.carried <> least(b.carried, greatest(0, b.used + b.pending - b.entitled - b.adjusted));
  get diagnostics n = row_count;
  return n;
end;
$$;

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
    if public._job_once('accrue_month', t.id::text, to_char(v_local, 'YYYY-MM')) then
      perform public.accrue_month(t.id, extract(year from v_local)::int);
    end if;
    perform public.expire_carried(t.id, v_local);
  end loop;
  return v_res;
end;
$$;

do $$
declare f text;
begin
  foreach f in array array['public._job_once(text, text, text)', 'public.purge_location_data(timestamptz)',
    'public.snapshot_usage(uuid, date)', 'public.leave_entitlement(public.leave_types, date, int)',
    'public.open_leave_year(uuid, int)', 'public.accrue_month(uuid, int)', 'public.expire_carried(uuid, date)',
    'public.run_daily_jobs(timestamptz)'] loop
    execute format('revoke execute on function %s from public, anon, authenticated', f);
  end loop;
end;
$$;

select cron.schedule('hr-daily-jobs', '5 * * * *', $$select public.run_daily_jobs(now())$$);
