-- A-09 · Platform & comms: subscriptions, invoices, usage_snapshots, notifications, push_tokens,
-- audit_log (append-only), support_access_grants.

-- ── subscriptions ────────────────────────────────────────────────────────────
create table public.subscriptions (
  id                   uuid primary key default gen_random_uuid(),
  tenant_id            uuid not null references public.tenants(id) on delete cascade,
  plan_id              uuid not null references public.plans(id),
  seats                int not null check (seats > 0),
  status               text not null default 'trial'
                       check (status in ('trial', 'active', 'past_due', 'suspended', 'cancelled')),
  current_period_start timestamptz,
  current_period_end   timestamptz,
  cancel_at            timestamptz,
  provider             text,                             -- payment provider id (Q10), behind an interface
  provider_ref         text,
  created_at           timestamptz not null default now(),
  updated_at           timestamptz not null default now(),
  unique (tenant_id, id),
  check (current_period_end is null or current_period_start is null or current_period_end > current_period_start)
);
create unique index subscriptions_one_current_per_tenant on public.subscriptions(tenant_id) where status <> 'cancelled';
create index subscriptions_plan_idx on public.subscriptions(plan_id);
create trigger subscriptions_updated_at before update on public.subscriptions
  for each row execute function public.set_updated_at();

-- ── invoices ─────────────────────────────────────────────────────────────────
create table public.invoices (
  id              uuid primary key default gen_random_uuid(),
  tenant_id       uuid not null references public.tenants(id) on delete cascade,
  subscription_id uuid,
  number          text not null unique,
  amount          numeric(12,2) not null check (amount >= 0),
  currency        text not null check (currency ~ '^[A-Z]{3}$'),
  status          text not null default 'draft' check (status in ('draft', 'open', 'paid', 'void', 'uncollectible')),
  period_start    date,
  period_end      date,
  issued_at       timestamptz,
  paid_at         timestamptz,
  provider_ref    text,
  pdf_path        text,
  created_at      timestamptz not null default now(),
  foreign key (tenant_id, subscription_id) references public.subscriptions(tenant_id, id)
);
create index invoices_tenant_idx       on public.invoices(tenant_id, issued_at desc);
create index invoices_subscription_idx on public.invoices(subscription_id);

-- ── usage_snapshots (daily, written by cron) ─────────────────────────────────
create table public.usage_snapshots (
  tenant_id             uuid not null references public.tenants(id) on delete cascade,
  snapshot_date         date not null,
  employee_count        int not null check (employee_count >= 0),
  active_employee_count int not null check (active_employee_count >= 0),
  created_at            timestamptz not null default now(),
  primary key (tenant_id, snapshot_date)
);

-- ── notifications ────────────────────────────────────────────────────────────
create table public.notifications (
  id         uuid primary key default gen_random_uuid(),
  tenant_id  uuid not null references public.tenants(id) on delete cascade,
  user_id    uuid not null references auth.users(id) on delete cascade,
  type       text not null,                              -- leave_decided, exception_pending, missing_checkout, …
  title_ar   text not null,
  title_en   text,
  body_ar    text,
  body_en    text,
  data       jsonb not null default '{}'::jsonb check (jsonb_typeof(data) = 'object'),  -- deep link payload
  read_at    timestamptz,
  created_at timestamptz not null default now()
);
create index notifications_tenant_idx      on public.notifications(tenant_id);
create index notifications_user_idx        on public.notifications(user_id, created_at desc);
create index notifications_user_unread_idx on public.notifications(user_id) where read_at is null;

-- ── push_tokens ──────────────────────────────────────────────────────────────
create table public.push_tokens (
  id           uuid primary key default gen_random_uuid(),
  tenant_id    uuid not null references public.tenants(id) on delete cascade,
  user_id      uuid not null references auth.users(id) on delete cascade,
  token        text not null unique,
  platform     text not null check (platform in ('ios', 'android', 'web')),
  last_seen_at timestamptz not null default now(),
  created_at   timestamptz not null default now()
);
create index push_tokens_tenant_idx on public.push_tokens(tenant_id);
create index push_tokens_user_idx   on public.push_tokens(user_id);

-- ── audit_log (append-only) ──────────────────────────────────────────────────
create table public.audit_log (
  id            bigint generated always as identity primary key,
  tenant_id     uuid references public.tenants(id) on delete cascade,  -- null for platform-level actions
  actor_user_id uuid,                                    -- auth.uid() of the actor (no FK: keep history if user is deleted)
  action        text not null,                           -- insert / update / delete / read / custom verb
  entity        text not null,                           -- table or logical entity
  entity_id     uuid,
  before        jsonb,
  after         jsonb,
  context       jsonb not null default '{}'::jsonb,      -- e.g. {"support_grant_id": …}
  at            timestamptz not null default now()
);
create index audit_log_tenant_idx on public.audit_log(tenant_id, at desc);
create index audit_log_entity_idx on public.audit_log(entity, entity_id);
create index audit_log_actor_idx  on public.audit_log(actor_user_id, at desc);

create or replace function public.audit_log_immutable()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  raise exception 'audit_log is append-only' using errcode = '42501';
end;
$$;
create trigger audit_log_no_update before update or delete on public.audit_log
  for each row execute function public.audit_log_immutable();
create trigger audit_log_no_truncate before truncate on public.audit_log
  for each statement execute function public.audit_log_immutable();

-- ── support_access_grants (company admin → Super Admin, time-boxed) ──────────
create table public.support_access_grants (
  id          uuid primary key default gen_random_uuid(),
  tenant_id   uuid not null references public.tenants(id) on delete cascade,
  granted_by  uuid not null,                             -- company admin (employee)
  granted_to  uuid not null references public.platform_admins(user_id) on delete cascade,
  scope       text[] not null check (cardinality(scope) > 0
                and scope <@ array['employees', 'attendance', 'leaves', 'projects', 'evaluations', 'settings']),
  reason      text not null check (length(trim(reason)) > 0),
  starts_at   timestamptz not null default now(),
  expires_at  timestamptz not null,
  revoked_at  timestamptz,
  revoked_by  uuid,
  created_at  timestamptz not null default now(),
  check (expires_at > starts_at),
  check (expires_at <= starts_at + interval '7 days'),   -- time-boxed (assumption: max 7 days)
  foreign key (tenant_id, granted_by) references public.employees(tenant_id, id),
  foreign key (tenant_id, revoked_by) references public.employees(tenant_id, id)
);
create index support_access_grants_tenant_idx on public.support_access_grants(tenant_id);
create index support_access_grants_to_idx     on public.support_access_grants(granted_to, expires_at);

alter table public.subscriptions         enable row level security;
alter table public.invoices              enable row level security;
alter table public.usage_snapshots       enable row level security;
alter table public.notifications         enable row level security;
alter table public.push_tokens           enable row level security;
alter table public.audit_log             enable row level security;
alter table public.support_access_grants enable row level security;
