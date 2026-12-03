-- A-03 · Core tenancy tables: plans, tenants, platform_admins, branches, departments, employees, user_roles.
-- Rules: every business table has tenant_id + index + RLS enabled (policies come in A-12/A-15; until then deny-all).
-- Cross-table references inside a tenant use composite FKs (tenant_id, id) so a row can never point at another tenant's row.

-- shared trigger: keep updated_at current
create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

-- ── plans (global catalog, not tenant data) ──────────────────────────────────
create table public.plans (
  id                 uuid primary key default gen_random_uuid(),
  code               text not null unique check (code ~ '^[a-z][a-z0-9_]*$'),   -- starter, growth, business, enterprise
  name_ar            text not null,
  name_en            text not null,
  max_employees      int check (max_employees is null or max_employees > 0),   -- null = custom / unlimited (Q1)
  price_per_employee numeric(10,2) check (price_per_employee is null or price_per_employee >= 0), -- null = [PRICE] (Q2)
  currency           text check (currency is null or currency ~ '^[A-Z]{3}$'),
  features           jsonb not null default '{}'::jsonb,
  sort_order         int not null default 0,
  active             boolean not null default true,
  created_at         timestamptz not null default now(),
  updated_at         timestamptz not null default now()
);
create trigger plans_updated_at before update on public.plans
  for each row execute function public.set_updated_at();

-- ── tenants ──────────────────────────────────────────────────────────────────
create table public.tenants (
  id             uuid primary key default gen_random_uuid(),
  name           text not null,                       -- display name (Arabic as entered, e.g. نايل تك)
  name_en        text,
  code           text not null unique check (code ~ '^[A-Z0-9][A-Z0-9-]{1,31}$'),   -- company code used at login, e.g. NILE-TECH
  country        text not null default 'EG' check (country ~ '^[A-Z]{2}$'),          -- ISO 3166-1 alpha-2
  timezone       text not null default 'Africa/Cairo',
  default_locale text not null default 'ar' check (default_locale in ('ar', 'en')),
  weekend_days   smallint[] not null default '{5,6}'  -- day of week as extract(dow): 0 = Sunday … 5 = Friday, 6 = Saturday
                 check (weekend_days <@ '{0,1,2,3,4,5,6}'::smallint[]),
  logo_path      text,
  brand_color    text check (brand_color is null or brand_color ~ '^#[0-9A-Fa-f]{6}$'),
  status         text not null default 'trial'
                 check (status in ('trial', 'active', 'past_due', 'suspended', 'cancelled')),
  plan_id        uuid references public.plans(id),
  trial_ends_at  timestamptz,
  settings       jsonb not null default jsonb_build_object(
                   'grace_minutes', 15,
                   'geofence', jsonb_build_object(
                     'radius_m', 100,
                     'accuracy_limit_m', 50,
                     'out_of_zone_policy', 'exception'),
                   'offline_window_hours', 12,
                   'location_retention_days', 90,
                   'evaluation_weights', jsonb_build_object(
                     'projects', 40, 'kpis', 25, 'discipline', 20, 'behavior', 15)),
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now()
);
create index tenants_plan_id_idx on public.tenants(plan_id);
create trigger tenants_updated_at before update on public.tenants
  for each row execute function public.set_updated_at();

-- ── platform_admins (SaaS owner staff; not tenant users) ─────────────────────
create table public.platform_admins (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

-- ── branches ─────────────────────────────────────────────────────────────────
create table public.branches (
  id         uuid primary key default gen_random_uuid(),
  tenant_id  uuid not null references public.tenants(id) on delete cascade,
  name_ar    text not null,
  name_en    text,
  address    text,
  active     boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (tenant_id, id)
);
create index branches_tenant_id_idx on public.branches(tenant_id);
create trigger branches_updated_at before update on public.branches
  for each row execute function public.set_updated_at();

-- ── departments ──────────────────────────────────────────────────────────────
create table public.departments (
  id           uuid primary key default gen_random_uuid(),
  tenant_id    uuid not null references public.tenants(id) on delete cascade,
  name_ar      text not null,
  name_en      text,
  min_presence int check (min_presence is null or min_presence >= 0),  -- min staff present (leave conflict check)
  active       boolean not null default true,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now(),
  unique (tenant_id, id)
);
create index departments_tenant_id_idx on public.departments(tenant_id);
create trigger departments_updated_at before update on public.departments
  for each row execute function public.set_updated_at();

-- ── employees ────────────────────────────────────────────────────────────────
-- shift_id is added in A-04 (shifts table).
create table public.employees (
  id              uuid primary key default gen_random_uuid(),
  tenant_id       uuid not null references public.tenants(id) on delete cascade,
  user_id         uuid unique references auth.users(id) on delete set null,  -- null until the invite is accepted
  employee_no     text,
  full_name_ar    text not null,
  full_name_en    text,
  email           text check (email is null or email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  phone           text check (phone is null or phone ~ '^\+?[0-9]{7,15}$'),
  job_title       text,
  department_id   uuid,
  branch_id       uuid,
  manager_id      uuid,
  work_type       public.work_type not null default 'office',
  hybrid_schedule jsonb check (hybrid_schedule is null or jsonb_typeof(hybrid_schedule) = 'object'), -- {"sun":"office","mon":"remote",…}
  hired_at        date,
  status          text not null default 'invited' check (status in ('invited', 'active', 'suspended', 'terminated')),
  avatar_path     text,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  unique (tenant_id, id),
  check (manager_id is null or manager_id <> id),
  check (email is not null or phone is not null),
  foreign key (tenant_id, department_id) references public.departments(tenant_id, id),
  foreign key (tenant_id, branch_id)     references public.branches(tenant_id, id),
  foreign key (tenant_id, manager_id)    references public.employees(tenant_id, id)
);
create index employees_tenant_id_idx     on public.employees(tenant_id);
create index employees_department_id_idx on public.employees(department_id);
create index employees_branch_id_idx     on public.employees(branch_id);
create index employees_manager_id_idx    on public.employees(manager_id);
create unique index employees_tenant_employee_no_key on public.employees(tenant_id, employee_no) where employee_no is not null;
create unique index employees_tenant_email_key       on public.employees(tenant_id, lower(email)) where email is not null;
create unique index employees_tenant_phone_key       on public.employees(tenant_id, phone) where phone is not null;
create trigger employees_updated_at before update on public.employees
  for each row execute function public.set_updated_at();

-- ── user_roles ───────────────────────────────────────────────────────────────
create table public.user_roles (
  id         uuid primary key default gen_random_uuid(),
  tenant_id  uuid not null references public.tenants(id) on delete cascade,
  user_id    uuid not null references auth.users(id) on delete cascade,
  role       public.app_role not null,
  created_at timestamptz not null default now(),
  unique (tenant_id, user_id, role)
);
create index user_roles_tenant_id_idx on public.user_roles(tenant_id);
create index user_roles_user_id_idx   on public.user_roles(user_id);

-- ── RLS on, deny-all until policies are added (A-12, A-15) ───────────────────
alter table public.plans           enable row level security;
alter table public.tenants         enable row level security;
alter table public.platform_admins enable row level security;
alter table public.branches        enable row level security;
alter table public.departments     enable row level security;
alter table public.employees       enable row level security;
alter table public.user_roles      enable row level security;
