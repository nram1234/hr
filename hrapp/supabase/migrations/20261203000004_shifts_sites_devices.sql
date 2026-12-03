-- A-04 · Shifts, employee_shifts, sites (+ employee_sites), devices, location_consents; employees.shift_id.

create extension if not exists btree_gist with schema extensions;  -- uuid equality inside exclusion constraints

-- ── shifts ───────────────────────────────────────────────────────────────────
create table public.shifts (
  id                uuid primary key default gen_random_uuid(),
  tenant_id         uuid not null references public.tenants(id) on delete cascade,
  name_ar           text not null,
  name_en           text,
  flexible          boolean not null default false,       -- "مرن": no fixed start, only required_minutes per day
  start_time        time,
  end_time          time,
  crosses_midnight  boolean generated always as (end_time <= start_time) stored,  -- e.g. 22:00 → 06:00
  required_minutes  int check (required_minutes is null or required_minutes between 1 and 1440),
  grace_minutes     int check (grace_minutes is null or grace_minutes between 0 and 240),  -- null = tenant default
  break_minutes     int not null default 0 check (break_minutes between 0 and 600),
  work_days         smallint[] not null default '{0,1,2,3,4}'      -- extract(dow): Sun..Thu
                    check (work_days <@ '{0,1,2,3,4,5,6}'::smallint[]),
  active            boolean not null default true,
  created_at        timestamptz not null default now(),
  updated_at        timestamptz not null default now(),
  unique (tenant_id, id),
  check (flexible or (start_time is not null and end_time is not null and start_time <> end_time)),
  check (not flexible or required_minutes is not null)
);
create index shifts_tenant_id_idx on public.shifts(tenant_id);
create trigger shifts_updated_at before update on public.shifts
  for each row execute function public.set_updated_at();

-- default shift on the employee; dated overrides in employee_shifts
alter table public.employees add column shift_id uuid;
alter table public.employees
  add constraint employees_shift_fk foreign key (tenant_id, shift_id) references public.shifts(tenant_id, id);
create index employees_shift_id_idx on public.employees(shift_id);

-- ── employee_shifts (effective date ranges, no overlap per employee) ─────────
create table public.employee_shifts (
  id             uuid primary key default gen_random_uuid(),
  tenant_id      uuid not null references public.tenants(id) on delete cascade,
  employee_id    uuid not null,
  shift_id       uuid not null,
  effective_from date not null,
  effective_to   date,                                   -- null = open-ended
  created_at     timestamptz not null default now(),
  check (effective_to is null or effective_to >= effective_from),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, shift_id)    references public.shifts(tenant_id, id),
  exclude using gist (
    employee_id with =,
    daterange(effective_from, effective_to, '[]') with &&
  )
);
create index employee_shifts_tenant_id_idx on public.employee_shifts(tenant_id);
create index employee_shifts_shift_id_idx  on public.employee_shifts(shift_id);

-- ── sites (geofence circles) ─────────────────────────────────────────────────
-- project_id FK is added in A-07 (projects table).
create table public.sites (
  id                 uuid primary key default gen_random_uuid(),
  tenant_id          uuid not null references public.tenants(id) on delete cascade,
  branch_id          uuid,                               -- set for kind = 'branch'
  name_ar            text not null,
  name_en            text,
  kind               text not null default 'branch' check (kind in ('branch', 'client', 'other')),
  location           extensions.geography(Point, 4326) not null,
  radius_m           int not null default 100 check (radius_m between 50 and 300),
  address            text,
  client_name        text,
  project_id         uuid,
  allowed_methods    public.check_method[] not null default '{gps}',
  out_of_zone_policy text check (out_of_zone_policy is null or out_of_zone_policy in ('reject', 'exception')), -- null = tenant default
  accuracy_limit_m   int check (accuracy_limit_m is null or accuracy_limit_m between 5 and 500),              -- null = tenant default
  wifi_bssids        text[] not null default '{}',
  qr_secret          text,                               -- never exposed to apps (column privileges in A-12)
  active             boolean not null default true,
  created_at         timestamptz not null default now(),
  updated_at         timestamptz not null default now(),
  unique (tenant_id, id),
  check (kind <> 'branch' or branch_id is not null),
  check (cardinality(allowed_methods) > 0),
  foreign key (tenant_id, branch_id) references public.branches(tenant_id, id)
);
create index sites_tenant_id_idx on public.sites(tenant_id);
create index sites_branch_id_idx on public.sites(branch_id);
create index sites_location_gix  on public.sites using gist(location);
create trigger sites_updated_at before update on public.sites
  for each row execute function public.set_updated_at();

-- field employees: sites they may check in at
create table public.employee_sites (
  tenant_id   uuid not null references public.tenants(id) on delete cascade,
  employee_id uuid not null,
  site_id     uuid not null,
  created_at  timestamptz not null default now(),
  primary key (employee_id, site_id),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, site_id)     references public.sites(tenant_id, id) on delete cascade
);
create index employee_sites_tenant_id_idx on public.employee_sites(tenant_id);
create index employee_sites_site_id_idx   on public.employee_sites(site_id);

-- ── devices (binding; one active per employee) ───────────────────────────────
create table public.devices (
  id           uuid primary key default gen_random_uuid(),
  tenant_id    uuid not null references public.tenants(id) on delete cascade,
  employee_id  uuid not null,
  device_hash  text not null check (length(device_hash) between 16 and 128),
  platform     text not null check (platform in ('ios', 'android')),
  model        text,
  os_version   text,
  app_version  text,
  status       text not null default 'pending' check (status in ('active', 'pending', 'revoked')),
  requested_at timestamptz not null default now(),
  approved_by  uuid,
  approved_at  timestamptz,
  revoked_by   uuid,
  revoked_at   timestamptz,
  created_at   timestamptz not null default now(),
  unique (tenant_id, id),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, approved_by) references public.employees(tenant_id, id),
  foreign key (tenant_id, revoked_by)  references public.employees(tenant_id, id)
);
create index devices_tenant_id_idx   on public.devices(tenant_id);
create index devices_employee_id_idx on public.devices(employee_id);
create unique index devices_one_active_per_employee on public.devices(employee_id) where status = 'active';
create unique index devices_one_open_per_hash      on public.devices(employee_id, device_hash) where status in ('active', 'pending');

-- ── location_consents ────────────────────────────────────────────────────────
create table public.location_consents (
  id           uuid primary key default gen_random_uuid(),
  tenant_id    uuid not null references public.tenants(id) on delete cascade,
  employee_id  uuid not null,
  text_version text not null,
  accepted_at  timestamptz not null default now(),
  platform     text check (platform is null or platform in ('ios', 'android')),
  app_version  text,
  unique (employee_id, text_version),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade
);
create index location_consents_tenant_id_idx on public.location_consents(tenant_id);

alter table public.shifts            enable row level security;
alter table public.employee_shifts   enable row level security;
alter table public.sites             enable row level security;
alter table public.employee_sites    enable row level security;
alter table public.devices           enable row level security;
alter table public.location_consents enable row level security;
