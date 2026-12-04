# HR SaaS — Supabase backend

Shared by the mobile app (`hrapp/`) and the web dashboard (`../Dashboard`). API contract: [`../docs/BACKEND_API.md`](../docs/BACKEND_API.md) (written in A-32).

## Environment

Development runs against the **hosted** Supabase project (no Docker / local stack on the dev machine — see `TASKS.md` A-00).

1. `cp .env.example .env` and fill it in (never commit `.env`).
2. The database direct host is IPv6-only; connect through the IPv4 **session pooler** (`SUPABASE_DB_HOST`).

## Migrations and tests

Migrations are ordered SQL files in `migrations/` (`<timestamp>_<name>.sql`). No manual dashboard schema changes.

```sh
cd scripts && npm install        # once (installs pg)
node db.mjs status               # applied vs pending
node db.mjs migrate              # apply pending, one transaction per file
node db.mjs test                 # run every pgTAP file in tests/ (each rolled back)
node db.mjs sql "select 1"       # ad-hoc query
node gen-types.mjs               # TS types for supabase-js → web/src/lib/database.types.ts (run after every migration)
```

The runner records applied files in `supabase_migrations.schema_migrations`, the same table the Supabase CLI uses, so `supabase db push` / `supabase test db` can take over once the CLI is installed.

## Layout

| Path | What |
|---|---|
| `migrations/` | schema, RLS, functions, cron — in order |
| `tests/` | pgTAP tests (tenant isolation first) |
| `functions/` | Edge Functions (Deno/TS), shared helpers in `functions/_shared/` |
| `seed.sql` | demo tenant نايل تك + second tenant (A-31) |
| `scripts/db.mjs` | migration + test runner |

## Demo data

```sh
node db.mjs seed          # idempotent; password for every demo login = SEED_PASSWORD in .env
```

| Login | Role |
|---|---|
| `hala.ramadan@niletech.test` | HR + company admin (نايل تك) |
| `amr.elsherif@niletech.test` | executive (read-only dashboard) |
| `mohamed.ali@niletech.test` | team lead + project manager (Mobile team) |
| `ahmed.samir@niletech.test` | employee (hybrid) |
| `hr@riyada.test` | HR of the second tenant (isolation checks) |
| `sa@hrsaas.test` | Super Admin |

All other Nile Tech people in `seed.sql` (`firstname.lastname@niletech.test`) can log in too.

Web check-ins (`channel = 'web'`, D20): Nour Adel (remote) and Ahmed Samir's home days check in from the browser;
on working days the seed also adds Karim's rejected out-of-zone web attempt today (shows the `web_unusual` alert).

## API, security model, jobs

See [`../docs/BACKEND_API.md`](../docs/BACKEND_API.md): claims, RLS matrix, every table/view/RPC with JSON, Edge Functions, Realtime, Storage, cron.

Security in one paragraph: every tenant table has `tenant_id` + RLS (policies `to authenticated` only); the
custom access token hook puts `tenant_id`, `employee_id`, `roles` in the JWT; raw coordinates are only readable via
`attendance_event_locations` (self / direct manager / HR) and are nulled after the retention period; all decisions go
through security-definer RPCs that re-check the caller; Super Admins read tenant data only through `support_read` with
a time-boxed grant (audited). `tests/17_tenant_isolation` attacks every tenant table; `tests/28_function_allowlist`
fails if a new RPC becomes callable without being documented.

Web check-in (D20): the browser portal calls the same `attendance_check` with `p_channel: 'web'` — no device
binding, no offline capture, company switch `settings.web_check_in_enabled`, optional `settings.web_accuracy_limit_m`;
both channels are rate-limited (10 calls / employee / 5 min). Clock for the web UI: `server_time()`.

## Hosted-project setup (done once, via Management API or dashboard)

- Auth → Hooks → Custom Access Token → `public.custom_access_token_hook` (**enabled**).
- Auth → sign-ups disabled (**done**).
- Edge Functions: deploy `functions/*` — needs a token with `edge_functions_write` (TASKS S-04).
- Secrets for functions: `SUPABASE_SERVICE_ROLE_KEY` is injected automatically; `FCM_SERVICE_ACCOUNT` later (Q12).
