# Working in Dashboard/ (Flutter Web dashboard)

Read `PROMPT.md`, `docs/DECISIONS.md` and `docs/OPEN_QUESTIONS.md` before changing anything.

## Progress tracking (always)

The whole build is tracked in `../TASKS.md` and `../PROGRESS.md` (repo root). Before any work: read `../TASKS.md` and the last entries of `../PROGRESS.md`, continue from the task in progress or the next open one. After each task: tick it, log it, commit `<TASK-ID>: <title>`. Never start work that isn't a task there — add it first.

## Ground rules

- **Scope** comes from `docs/ANALYSIS.ar.md`. Do not add modules that are listed as out of scope for v1 (full payroll, ATS/recruitment, asset management).
- **Designs** are in `design/` (`design/screens/` = this app's screens). Match layout, copy and tokens. The `.dc.html` files use CSS variables (`--br`, `--tx`, …) that map 1:1 to `design/tokens.json` (see `design/README.md`).
- **Tokens**: never hardcode colors, font sizes, spacing or radii in widgets. Use `lib/core/theme` (`context.hr`, `HrType`, `HrSpace`, `HrRadius`). If a token is missing, add it to `design/tokens.json` and `lib/core/theme` first — in **both** `hrapp/` and `Dashboard/`.
- **RTL first**: Arabic is the default locale; every screen must also work in English (LTR). Use `EdgeInsetsDirectional`, `AlignmentDirectional`, `start/end` — never `left/right` for layout.
- **Status = dot + word**, never color alone.
- **Security**: tenant isolation is enforced by Postgres RLS — never filter by tenant only on the client. Time and geofence checks happen on the server (Edge Function / SQL), never trusted from the device.
- **Privacy**: location is captured only at check-in / check-out. No background location, no continuous tracking.
- Run `flutter analyze` and the tests before you say a task is done.
- Ask before: changing the database schema after migrations are applied, adding a paid third-party service, or changing a decision in `docs/DECISIONS.md`.
- The backend is `../hrapp/supabase/` (contract: `../hrapp/docs/BACKEND_API.md`). Don't create another backend.
- `lib/core/theme/` must stay identical to `../hrapp/lib/core/theme/`.
