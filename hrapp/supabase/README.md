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

## Still to document (later tasks)

Function list with request/response JSON, RLS overview, cron jobs, storage buckets, manual dashboard steps (auth hook, secrets).
