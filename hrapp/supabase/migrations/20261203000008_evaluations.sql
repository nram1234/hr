-- A-08 · Evaluation tables: evaluation_criteria, evaluation_cycles, evaluations, evaluation_results.
-- Spec column "group" is named criteria_group ("group" is a reserved word).

create table public.evaluation_criteria (
  id             uuid primary key default gen_random_uuid(),
  tenant_id      uuid not null references public.tenants(id) on delete cascade,
  name_ar        text not null,
  name_en        text,
  criteria_group text not null check (criteria_group in ('projects', 'kpis', 'discipline', 'behavior')),
  weight         numeric(5,2) not null default 0 check (weight between 0 and 100),  -- weight inside its group
  kind           text not null default 'manual' check (kind in ('auto', 'manual')),
  sort_order     int not null default 0,
  active         boolean not null default true,
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now(),
  unique (tenant_id, id)
);
create index evaluation_criteria_tenant_idx on public.evaluation_criteria(tenant_id);
create trigger evaluation_criteria_updated_at before update on public.evaluation_criteria
  for each row execute function public.set_updated_at();

create table public.evaluation_cycles (
  id           uuid primary key default gen_random_uuid(),
  tenant_id    uuid not null references public.tenants(id) on delete cascade,
  type         public.cycle_type not null,
  name         text,
  project_id   uuid,                                     -- for type = 'project'
  period_start date not null,
  period_end   date not null,
  stage        public.cycle_stage not null default 'open',
  weights      jsonb not null check (jsonb_typeof(weights) = 'object'),  -- snapshot of tenant weights at open
  deadlines    jsonb not null default '{}'::jsonb check (jsonb_typeof(deadlines) = 'object'),  -- {self, manager, calibration}
  opened_by    uuid,
  opened_at    timestamptz not null default now(),
  published_at timestamptz,
  closed_at    timestamptz,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now(),
  unique (tenant_id, id),
  check (period_end >= period_start),
  check (type <> 'project' or project_id is not null),
  foreign key (tenant_id, project_id) references public.projects(tenant_id, id),
  foreign key (tenant_id, opened_by)  references public.employees(tenant_id, id)
);
create index evaluation_cycles_tenant_idx on public.evaluation_cycles(tenant_id, period_start desc);
create unique index evaluation_cycles_one_per_period
  on public.evaluation_cycles(tenant_id, type, period_start) where type <> 'project';
create trigger evaluation_cycles_updated_at before update on public.evaluation_cycles
  for each row execute function public.set_updated_at();

create table public.evaluations (
  id               uuid primary key default gen_random_uuid(),
  tenant_id        uuid not null references public.tenants(id) on delete cascade,
  cycle_id         uuid not null,
  employee_id      uuid not null,                        -- person being evaluated
  evaluator_id     uuid not null,                        -- = employee_id for self
  kind             text not null check (kind in ('self', 'manager', 'calibration', 'peer')),
  scores           jsonb not null default '{}'::jsonb check (jsonb_typeof(scores) = 'object'),       -- {criteria_id: 1..5}
  auto_scores      jsonb not null default '{}'::jsonb check (jsonb_typeof(auto_scores) = 'object'),  -- from compute_auto_scores
  total            numeric(5,2) check (total is null or total between 0 and 100),
  notes            text,
  development_plan text,
  status           text not null default 'draft' check (status in ('draft', 'submitted')),
  submitted_at     timestamptz,
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  unique (tenant_id, id),
  unique (cycle_id, employee_id, evaluator_id, kind),
  check (kind <> 'self' or evaluator_id = employee_id),
  foreign key (tenant_id, cycle_id)     references public.evaluation_cycles(tenant_id, id) on delete cascade,
  foreign key (tenant_id, employee_id)  references public.employees(tenant_id, id) on delete cascade,
  foreign key (tenant_id, evaluator_id) references public.employees(tenant_id, id)
);
create index evaluations_tenant_idx    on public.evaluations(tenant_id);
create index evaluations_cycle_idx     on public.evaluations(cycle_id);
create index evaluations_employee_idx  on public.evaluations(employee_id);
create index evaluations_evaluator_idx on public.evaluations(evaluator_id);
create trigger evaluations_updated_at before update on public.evaluations
  for each row execute function public.set_updated_at();

create table public.evaluation_results (
  id           uuid primary key default gen_random_uuid(),
  tenant_id    uuid not null references public.tenants(id) on delete cascade,
  cycle_id     uuid not null,
  employee_id  uuid not null,
  final_total  numeric(5,2) not null check (final_total between 0 and 100),
  band         text,                                     -- e.g. excellent / good / needs_improvement
  breakdown    jsonb not null default '{}'::jsonb check (jsonb_typeof(breakdown) = 'object'),  -- per group, for the mobile breakdown
  manager_note text,
  published_at timestamptz,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now(),
  unique (cycle_id, employee_id),
  foreign key (tenant_id, cycle_id)    references public.evaluation_cycles(tenant_id, id) on delete cascade,
  foreign key (tenant_id, employee_id) references public.employees(tenant_id, id) on delete cascade
);
create index evaluation_results_tenant_idx   on public.evaluation_results(tenant_id);
create index evaluation_results_employee_idx on public.evaluation_results(employee_id);
create trigger evaluation_results_updated_at before update on public.evaluation_results
  for each row execute function public.set_updated_at();

alter table public.evaluation_criteria enable row level security;
alter table public.evaluation_cycles   enable row level security;
alter table public.evaluations         enable row level security;
alter table public.evaluation_results  enable row level security;
