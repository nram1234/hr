-- A-05 · Attendance tables: attendance_events, attendance_days, regularization_requests, site_visits, presence_status.

-- ── attendance_events (every check-in/out attempt, accepted or not) ──────────
create table public.attendance_events (
  id                  uuid primary key default gen_random_uuid(),
  tenant_id           uuid not null references public.tenants(id) on delete cascade,
  employee_id         uuid not null,
  kind                text not null check (kind in ('in', 'out')),
  work_date           date not null,                      -- the attendance day this counts toward (night shifts!)
  server_time         timestamptz not null default now(), -- authoritative time
  client_time         timestamptz,                        -- informational only, never trusted
  captured_offline_at timestamptz,                        -- device time when queued offline
  uploaded_late       boolean not null default false,
  position            extensions.geography(Point, 4326),  -- raw coords; nulled after retention (A-29)
  accuracy_m          numeric(8,2) check (accuracy_m is null or accuracy_m >= 0),
  distance_m          numeric(10,2) check (distance_m is null or distance_m >= 0),
  site_id             uuid,
  method              public.check_method not null default 'gps',
  device_id           uuid,
  is_mock             boolean not null default false,
  idempotency_key     text not null check (length(idempotency_key) between 8 and 128),
  result              public.event_result not null,
  reject_reason       text,                               -- device_not_bound, gps_too_weak, mock_location, outside_zone, …
  exception_reason    text,                               -- employee's reason for an out-of-zone request
  decided_by          uuid,
  decided_at          timestamptz,
  decision_note       text,
  created_at          timestamptz not null default now(),
  unique (tenant_id, id),
  unique (employee_id, idempotency_key),
  check (result <> 'rejected' or reject_reason is not null),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, site_id)     references public.sites(tenant_id, id),
  foreign key (tenant_id, device_id)   references public.devices(tenant_id, id),
  foreign key (tenant_id, decided_by)  references public.employees(tenant_id, id)
);
create index attendance_events_tenant_time_idx   on public.attendance_events(tenant_id, server_time desc);
create index attendance_events_employee_date_idx on public.attendance_events(employee_id, work_date);
create index attendance_events_site_id_idx       on public.attendance_events(site_id);
create index attendance_events_pending_idx       on public.attendance_events(tenant_id) where result = 'pending_exception';

-- ── attendance_days (one row per employee per day, computed server-side) ─────
create table public.attendance_days (
  id                   uuid primary key default gen_random_uuid(),
  tenant_id            uuid not null references public.tenants(id) on delete cascade,
  employee_id          uuid not null,
  work_date            date not null,
  shift_id             uuid,
  status               public.day_status not null default 'pending',
  first_in             timestamptz,
  last_out             timestamptz,
  worked_minutes       int not null default 0 check (worked_minutes >= 0),
  late_minutes         int not null default 0 check (late_minutes >= 0),
  early_leave_minutes  int not null default 0 check (early_leave_minutes >= 0),
  overtime_minutes     int not null default 0 check (overtime_minutes >= 0),
  break_minutes        int not null default 0 check (break_minutes >= 0),
  auto_closed          boolean not null default false,
  needs_regularization boolean not null default false,
  note                 text,
  created_at           timestamptz not null default now(),
  updated_at           timestamptz not null default now(),
  unique (tenant_id, id),
  unique (employee_id, work_date),
  check (last_out is null or first_in is null or last_out >= first_in),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, shift_id)    references public.shifts(tenant_id, id)
);
create index attendance_days_tenant_date_idx on public.attendance_days(tenant_id, work_date);
create trigger attendance_days_updated_at before update on public.attendance_days
  for each row execute function public.set_updated_at();

-- ── regularization_requests (fix a missing/incorrect check-in/out) ───────────
create table public.regularization_requests (
  id            uuid primary key default gen_random_uuid(),
  tenant_id     uuid not null references public.tenants(id) on delete cascade,
  employee_id   uuid not null,
  work_date     date not null,
  requested_in  timestamptz,
  requested_out timestamptz,
  reason        text not null check (length(trim(reason)) > 0),
  status        public.request_status not null default 'pending_manager',
  approver_id   uuid,
  decided_at    timestamptz,
  note          text,
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now(),
  unique (tenant_id, id),
  check (requested_in is not null or requested_out is not null),
  check (requested_out is null or requested_in is null or requested_out > requested_in),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, approver_id) references public.employees(tenant_id, id)
);
create index regularization_requests_tenant_status_idx on public.regularization_requests(tenant_id, status);
create index regularization_requests_employee_idx      on public.regularization_requests(employee_id, work_date);
create unique index regularization_one_open_per_day
  on public.regularization_requests(employee_id, work_date) where status in ('pending_manager', 'pending_hr');
create trigger regularization_requests_updated_at before update on public.regularization_requests
  for each row execute function public.set_updated_at();

-- ── site_visits (field employees, Phase 2 UI) ────────────────────────────────
create table public.site_visits (
  id                    uuid primary key default gen_random_uuid(),
  tenant_id             uuid not null references public.tenants(id) on delete cascade,
  employee_id           uuid not null,
  site_id               uuid not null,
  check_in_event        uuid,
  check_out_event       uuid,
  started_at            timestamptz,
  ended_at              timestamptz,
  duration_minutes      int check (duration_minutes is null or duration_minutes >= 0),
  photo_path            text,
  note                  text,
  client_signature_path text,
  completed             boolean not null default false,
  created_at            timestamptz not null default now(),
  updated_at            timestamptz not null default now(),
  unique (tenant_id, id),
  check (ended_at is null or started_at is null or ended_at >= started_at),
  foreign key (tenant_id, employee_id)     references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, site_id)         references public.sites(tenant_id, id),
  foreign key (tenant_id, check_in_event)  references public.attendance_events(tenant_id, id),
  foreign key (tenant_id, check_out_event) references public.attendance_events(tenant_id, id)
);
create index site_visits_tenant_idx   on public.site_visits(tenant_id, started_at desc);
create index site_visits_employee_idx on public.site_visits(employee_id);
create index site_visits_site_idx     on public.site_visits(site_id);
create trigger site_visits_updated_at before update on public.site_visits
  for each row execute function public.set_updated_at();

-- ── presence_status (remote workers: available / meeting / break) ────────────
create table public.presence_status (
  employee_id uuid primary key,
  tenant_id   uuid not null references public.tenants(id) on delete cascade,
  status      text not null default 'available' check (status in ('available', 'meeting', 'break')),
  updated_at  timestamptz not null default now(),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade
);
create index presence_status_tenant_idx on public.presence_status(tenant_id);
create trigger presence_status_updated_at before update on public.presence_status
  for each row execute function public.set_updated_at();

alter table public.attendance_events       enable row level security;
alter table public.attendance_days         enable row level security;
alter table public.regularization_requests enable row level security;
alter table public.site_visits             enable row level security;
alter table public.presence_status         enable row level security;
