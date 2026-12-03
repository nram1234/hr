-- A-07 · Work tables: projects, project_members, tasks, timesheet_entries, daily_reports (+ sites.project_id FK).

-- ── projects ─────────────────────────────────────────────────────────────────
create table public.projects (
  id           uuid primary key default gen_random_uuid(),
  tenant_id    uuid not null references public.tenants(id) on delete cascade,
  name         text not null,
  client_name  text,
  manager_id   uuid,                                     -- project manager (employee)
  start_date   date,
  end_date     date,
  hours_budget numeric(10,2) check (hours_budget is null or hours_budget >= 0),
  status       text not null default 'active'
               check (status in ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now(),
  unique (tenant_id, id),
  check (end_date is null or start_date is null or end_date >= start_date),
  foreign key (tenant_id, manager_id) references public.employees(tenant_id, id)
);
create index projects_tenant_idx  on public.projects(tenant_id, status);
create index projects_manager_idx on public.projects(manager_id);
create trigger projects_updated_at before update on public.projects
  for each row execute function public.set_updated_at();

alter table public.sites
  add constraint sites_project_fk foreign key (tenant_id, project_id) references public.projects(tenant_id, id);
create index sites_project_id_idx on public.sites(project_id);

-- ── project_members ──────────────────────────────────────────────────────────
create table public.project_members (
  id             uuid primary key default gen_random_uuid(),
  tenant_id      uuid not null references public.tenants(id) on delete cascade,
  project_id     uuid not null,
  employee_id    uuid not null,
  role           text,                                   -- e.g. Flutter Developer
  allocation_pct int not null default 100 check (allocation_pct between 0 and 100),
  joined_on      date,
  left_on        date,
  created_at     timestamptz not null default now(),
  unique (project_id, employee_id),
  check (left_on is null or joined_on is null or left_on >= joined_on),
  foreign key (tenant_id, project_id)  references public.projects(tenant_id, id) on delete cascade,
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade
);
create index project_members_tenant_idx   on public.project_members(tenant_id);
create index project_members_employee_idx on public.project_members(employee_id);

-- ── tasks ────────────────────────────────────────────────────────────────────
create table public.tasks (
  id               uuid primary key default gen_random_uuid(),
  tenant_id        uuid not null references public.tenants(id) on delete cascade,
  project_id       uuid not null,
  title            text not null,
  assignee_id      uuid,
  status           text not null default 'todo' check (status in ('todo', 'in_progress', 'done', 'cancelled')),
  due_date         date,
  estimate_minutes int check (estimate_minutes is null or estimate_minutes > 0),
  completed_at     timestamptz,
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  unique (tenant_id, id),
  foreign key (tenant_id, project_id)  references public.projects(tenant_id, id) on delete cascade,
  foreign key (tenant_id, assignee_id) references public.employees(tenant_id, id)
);
create index tasks_tenant_idx   on public.tasks(tenant_id);
create index tasks_project_idx  on public.tasks(project_id);
create index tasks_assignee_idx on public.tasks(assignee_id);
create trigger tasks_updated_at before update on public.tasks
  for each row execute function public.set_updated_at();

-- ── timesheet_entries ────────────────────────────────────────────────────────
create table public.timesheet_entries (
  id          uuid primary key default gen_random_uuid(),
  tenant_id   uuid not null references public.tenants(id) on delete cascade,
  employee_id uuid not null,
  project_id  uuid not null,
  task_id     uuid,
  work_date   date not null,
  minutes     int not null default 0 check (minutes between 0 and 1440),  -- 0 while a timer is running
  source      text not null default 'manual' check (source in ('timer', 'manual')),
  started_at  timestamptz,
  ended_at    timestamptz,
  note        text,
  status      text not null default 'draft' check (status in ('draft', 'submitted', 'approved', 'rejected')),
  reviewer_id uuid,
  reviewed_at timestamptz,
  review_note text,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now(),
  unique (tenant_id, id),
  check (ended_at is null or started_at is null or ended_at >= started_at),
  check (source <> 'timer' or started_at is not null),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, project_id)  references public.projects(tenant_id, id),
  foreign key (tenant_id, task_id)     references public.tasks(tenant_id, id),
  foreign key (tenant_id, reviewer_id) references public.employees(tenant_id, id)
);
create index timesheet_entries_tenant_idx   on public.timesheet_entries(tenant_id, status);
create index timesheet_entries_employee_idx on public.timesheet_entries(employee_id, work_date);
create index timesheet_entries_project_idx  on public.timesheet_entries(project_id);
create index timesheet_entries_task_idx     on public.timesheet_entries(task_id);
create unique index timesheet_one_running_timer
  on public.timesheet_entries(employee_id) where source = 'timer' and ended_at is null;
create trigger timesheet_entries_updated_at before update on public.timesheet_entries
  for each row execute function public.set_updated_at();

-- ── daily_reports ────────────────────────────────────────────────────────────
create table public.daily_reports (
  id           uuid primary key default gen_random_uuid(),
  tenant_id    uuid not null references public.tenants(id) on delete cascade,
  employee_id  uuid not null,
  work_date    date not null,
  plan         jsonb not null default '[]'::jsonb check (jsonb_typeof(plan) = 'array'),  -- [{text, done, project_id}]
  done_text    text,
  blockers     text,
  submitted_at timestamptz,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now(),
  unique (employee_id, work_date),
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade
);
create index daily_reports_tenant_idx on public.daily_reports(tenant_id, work_date);
create trigger daily_reports_updated_at before update on public.daily_reports
  for each row execute function public.set_updated_at();

alter table public.projects          enable row level security;
alter table public.project_members   enable row level security;
alter table public.tasks             enable row level security;
alter table public.timesheet_entries enable row level security;
alter table public.daily_reports     enable row level security;
