-- A-06 · Leave tables: leave_types, leave_balances, leave_requests, holidays.
-- Policies are tenant data (Q4) — nothing about days or rules is hardcoded.

-- ── leave_types ──────────────────────────────────────────────────────────────
create table public.leave_types (
  id                    uuid primary key default gen_random_uuid(),
  tenant_id             uuid not null references public.tenants(id) on delete cascade,
  code                  text not null check (code ~ '^[a-z][a-z0-9_]*$'),  -- annual, casual, sick, unpaid, maternity, …
  name_ar               text not null,
  name_en               text,
  paid                  boolean not null default true,
  tracks_balance        boolean not null default true,     -- false for e.g. unpaid / mission
  requires_attachment   boolean not null default false,
  requires_hr_approval  boolean not null default false,
  counts_weekends       boolean not null default false,
  allows_half_day       boolean not null default true,
  accrual               jsonb not null default '{"per_year": 0, "by_service_years": [], "monthly": false}'::jsonb
                        check (jsonb_typeof(accrual) = 'object'),
  carry_over_max        numeric(6,2) check (carry_over_max is null or carry_over_max >= 0),
  expires_after_months  int check (expires_after_months is null or expires_after_months > 0),
  max_days_per_request  numeric(6,2) check (max_days_per_request is null or max_days_per_request > 0),
  color_role            text not null default 'leave',     -- status token role used by both apps
  sort_order            int not null default 0,
  active                boolean not null default true,
  created_at            timestamptz not null default now(),
  updated_at            timestamptz not null default now(),
  unique (tenant_id, id),
  unique (tenant_id, code)
);
create index leave_types_tenant_idx on public.leave_types(tenant_id);
create trigger leave_types_updated_at before update on public.leave_types
  for each row execute function public.set_updated_at();

-- ── leave_balances ───────────────────────────────────────────────────────────
create table public.leave_balances (
  id            uuid primary key default gen_random_uuid(),
  tenant_id     uuid not null references public.tenants(id) on delete cascade,
  employee_id   uuid not null,
  leave_type_id uuid not null,
  year          int not null check (year between 2000 and 2100),
  entitled      numeric(6,2) not null default 0 check (entitled >= 0),
  carried       numeric(6,2) not null default 0 check (carried >= 0),
  adjusted      numeric(6,2) not null default 0,           -- HR manual adjustments (audited), may be negative
  used          numeric(6,2) not null default 0 check (used >= 0),
  pending       numeric(6,2) not null default 0 check (pending >= 0),
  available     numeric(6,2) generated always as (entitled + carried + adjusted - used - pending) stored,
  updated_at    timestamptz not null default now(),
  unique (tenant_id, id),
  unique (employee_id, leave_type_id, year),
  constraint leave_balances_never_negative check (entitled + carried + adjusted - used - pending >= 0),
  foreign key (tenant_id, employee_id)   references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, leave_type_id) references public.leave_types(tenant_id, id) on delete cascade
);
create index leave_balances_tenant_idx on public.leave_balances(tenant_id, year);
create index leave_balances_type_idx   on public.leave_balances(leave_type_id);
create trigger leave_balances_updated_at before update on public.leave_balances
  for each row execute function public.set_updated_at();

-- ── leave_requests ───────────────────────────────────────────────────────────
create table public.leave_requests (
  id                 uuid primary key default gen_random_uuid(),
  tenant_id          uuid not null references public.tenants(id) on delete cascade,
  employee_id        uuid not null,
  leave_type_id      uuid not null,
  start_date         date not null,
  end_date           date not null,
  half_day           boolean not null default false,
  half_day_part      text check (half_day_part is null or half_day_part in ('am', 'pm')),
  working_days       numeric(5,1) not null check (working_days >= 0),  -- computed server-side (A-21)
  reason             text,
  attachment_path    text,
  status             public.request_status not null default 'pending_manager',
  manager_id         uuid,
  manager_decided_at timestamptz,
  hr_id              uuid,
  hr_decided_at      timestamptz,
  decision_note      text,
  cancelled_at       timestamptz,
  created_at         timestamptz not null default now(),
  updated_at         timestamptz not null default now(),
  unique (tenant_id, id),
  check (end_date >= start_date),
  check (not half_day or start_date = end_date),
  foreign key (tenant_id, employee_id)   references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, leave_type_id) references public.leave_types(tenant_id, id),
  foreign key (tenant_id, manager_id)    references public.employees(tenant_id, id),
  foreign key (tenant_id, hr_id)         references public.employees(tenant_id, id),
  -- an employee can't have two live requests covering the same day
  constraint leave_requests_no_overlap exclude using gist (
    employee_id with =,
    daterange(start_date, end_date, '[]') with &&
  ) where (status in ('pending_manager', 'pending_hr', 'approved'))
);
create index leave_requests_tenant_status_idx on public.leave_requests(tenant_id, status);
create index leave_requests_tenant_dates_idx  on public.leave_requests(tenant_id, start_date, end_date);
create index leave_requests_employee_idx      on public.leave_requests(employee_id);
create index leave_requests_type_idx          on public.leave_requests(leave_type_id);
create trigger leave_requests_updated_at before update on public.leave_requests
  for each row execute function public.set_updated_at();

-- ── holidays ─────────────────────────────────────────────────────────────────
create table public.holidays (
  id         uuid primary key default gen_random_uuid(),
  tenant_id  uuid not null references public.tenants(id) on delete cascade,
  date       date not null,
  name_ar    text not null,
  name_en    text,
  created_at timestamptz not null default now(),
  unique (tenant_id, date)
);

alter table public.leave_types    enable row level security;
alter table public.leave_balances enable row level security;
alter table public.leave_requests enable row level security;
alter table public.holidays       enable row level security;
