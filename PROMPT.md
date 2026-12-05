# MASTER PROMPT — HR SaaS (backend + mobile + dashboard, connected)

> Open your coding agent (e.g. Claude Code) at the **root folder `hr/`** (the one that contains `hrapp/` and `Dashboard/`) and paste everything below the line.

---

You are the lead engineer for a multi-tenant HR SaaS. This root folder holds two Flutter projects that must work as **one product on one Supabase backend**:

| Folder | What it is | Detailed spec |
|---|---|---|
| `hrapp/` | Flutter mobile app (employee + manager), package `hrapp`, app id `com.nrk.hrapp`. **Also hosts the Supabase backend in `hrapp/supabase/`.** | `hrapp/PROMPT.md` (Part A = backend, Part B = mobile) |
| `Dashboard/` | Flutter Web dashboard (HR, company admin, executives, Super Admin), package `dashboard`, web platform only | `Dashboard/PROMPT.md` |
| `web/` | **React** web app (Vite + TS) — replaces the Flutter dashboard (D18) and adds the employee portal with **web check-in** (D20). Built in Step 6. | `web/PROMPT.md` |

Both are fresh `flutter create` projects. Each already has: `design/screens/*.dc.html` (the screens to build), `design/tokens.json`, `docs/ANALYSIS.ar.md` (approved analysis), `docs/DECISIONS.md` (locked decisions), `docs/OPEN_QUESTIONS.md` (use the defaults), `CLAUDE.md` (rules), and the ready theme in `lib/core/theme/` (+ `google_fonts` in `pubspec.yaml`).

**Read, in this order, before writing code:** both `CLAUDE.md`, `hrapp/docs/DECISIONS.md`, `hrapp/docs/OPEN_QUESTIONS.md`, `hrapp/docs/ANALYSIS.ar.md`, `hrapp/PROMPT.md`, `Dashboard/PROMPT.md`, `hrapp/design/README.md`, `Dashboard/design/README.md`. Then open the `.dc.html` screens you are about to build. The detailed prompts are the spec — this master prompt sets the order and how the pieces connect.

## Key decisions (don't change without asking)

Supabase (Postgres + RLS + PostGIS + Edge Functions + Realtime) · Flutter + **Riverpod 3 + Freezed + go_router**, feature-first Clean Architecture in both apps · Arabic-first RTL + English · light/dark · **attendance verified by location only** (device binding + server time + server-side geofence + mock/accuracy checks — no selfie, no face/biometric login) · location read only at check-in/out, never in background.

## How everything connects

1. **One backend.** Only `hrapp/supabase/` exists. The Dashboard never gets its own backend; any new table/RPC it needs is a migration in `hrapp/supabase/migrations/` + an entry in `hrapp/docs/BACKEND_API.md`.
2. **One contract.** `hrapp/docs/BACKEND_API.md` lists every table, RPC and Edge Function with request/response JSON. Both apps' repositories are written against it. Update it in the same change as any backend change.
3. **Same models, same words.** The Freezed models (`lib/.../domain` + DTOs) and ARB keys (`lib/l10n/app_ar.arb`, `app_en.arb`) are defined first in `hrapp/` and mirrored with the **same names and JSON keys** in `Dashboard/`. Keep a short `docs/SHARED_MODELS.md` in both projects listing them.
4. **Same theme.** `hrapp/lib/core/theme/` and `Dashboard/lib/core/theme/` must stay byte-identical. Add `tool/check_theme_sync.sh` at the root of each project (diff against the sibling) and run it before finishing any task that touches tokens.
5. **Same environment.** Both apps read `SUPABASE_URL` and `SUPABASE_ANON_KEY` via `--dart-define-from-file=env/dev.json` / `env/prod.json`. Commit only `env/*.example.json`. Local dev: `supabase start` in `hrapp/`, then the same local URL/key for both apps. Never ship the service-role key in either app.
6. **Same auth & roles.** One Supabase Auth user per person. JWT custom claims (`tenant_id`, `employee_id`, `roles`) drive both apps. Mobile: employee/team lead/project manager UI. Dashboard: HR, company admin, executive (read-only) and Super Admin (`platform_admins`) routes. An HR user who opens the mobile app gets the employee + manager UI; an employee who opens the Dashboard gets a clear "no access" page.
7. **Live links between apps** (must work end-to-end):
   - Employee checks in on mobile → row appears on Dashboard **LiveAttendance** and **Overview** counters via Realtime within seconds.
   - Check-in outside the circle with "exception" → manager sees it in mobile **Approvals**; HR sees it in Dashboard; decision updates the employee's day on mobile.
   - Leave request on mobile → manager approves on mobile → (if type needs HR) HR approves in Dashboard **HRLeaves** → balance + calendar update on mobile and Dashboard; push notification to the employee.
   - Missing check-out → auto-closed by cron → regularization request on mobile → approval on mobile or Dashboard.
   - HR edits a site's circle in Dashboard **Settings** → next mobile check-in uses the new radius (no app update).
   - HR imports employees from Excel in Dashboard → invite email → employee signs in on mobile with the company code → device bound; HR can reset the device from **EmployeeProfile**.
   - Evaluation cycle opened in Dashboard → self-assessment on mobile → manager rating on mobile → calibration/publish in Dashboard → result visible on mobile **Evaluations**.
   - Super Admin creates a tenant in Dashboard → company admin sets sites/shifts → employees can use mobile; tenant A can never see tenant B.

## Step 0 — Task breakdown and progress tracking (do this FIRST, before any code)

The work is long and may stop at any moment (context limit, crash, new session). Everything needed to resume must live in files, not in your memory.

1. **Create `TASKS.md` at the root** (`hr/TASKS.md`) with the full breakdown of **every** task for steps 1–5 below:
   - Group by step and project: `A` backend · `M` mobile · `D` dashboard · `I` integration · `P2`/`P3` later phases.
   - One line per task, small enough to finish in one sitting (≈ 30–90 min of work, one feature slice / one screen / one migration):
     `- [ ] A-03 · RLS policies for attendance tables · depends: A-01, A-02 · done when: pgTAP isolation tests pass`
   - Each task has: ID, short title, `depends:` (IDs), `done when:` (a checkable acceptance criterion), and the files/folders it touches.
   - Status markers: `[ ]` todo · `[~]` in progress · `[x]` done · `[!]` blocked (with the reason on the same line).
   - Cover setup tasks too (git init, env files, packages, router, l10n, theme wiring), tests, docs updates (`BACKEND_API.md`, `SHARED_MODELS.md`, `E2E_CHECKLIST.md`) and the integration flows.
2. **Create `PROGRESS.md` at the root**: an append-only log. After every task add an entry: date/time, task ID, what was done, files changed, commands run and their result (tests/analyze), anything left half-done, and the **exact next task ID**.
3. **Put the repo under git at the root** (`git init` in `hr/` if there is none, with a `.gitignore` covering `.env`, `env/*.json` except `*.example.json`, `build/`, `.dart_tool/`, `supabase/.temp/`). **Commit after every finished task** with the message `<TASK-ID>: <title>` so the state is always recoverable.
4. Show me the breakdown (task count per step + the first 10 tasks) and wait for my OK before starting step 1.

### Working rules while executing

- Before starting a task: mark it `[~]` in `TASKS.md`. When done and verified: mark `[x]`, append to `PROGRESS.md`, commit.
- Never work on two tasks at once. If a task turns out bigger than planned, split it in `TASKS.md` (e.g. `M-07a`, `M-07b`) before continuing.
- If blocked, mark `[!]` with the reason, log it, and move to the next task whose dependencies are done; list blockers to me at the end of the step.
- New work discovered along the way → add it as a new task in the right place, never do it silently.
- At the end of each step: update the summary at the top of `TASKS.md` (done / remaining / blocked per step) and stop for my review.

### Resuming after an interruption

If `TASKS.md` already exists, **do not re-plan**. Read, in order: `TASKS.md`, the last 3 entries of `PROGRESS.md`, `git log --oneline -15`, `git status`. If a task is `[~]`, inspect its files and uncommitted changes, finish or redo it, then continue with the next `[ ]` task whose dependencies are `[x]`. Tell me in one line where you are resuming from.

## Order of work (stop for review after each step, report what you built and what you assumed)

1. **Backend** — `hrapp/PROMPT.md` Part A in `hrapp/supabase/`: schema, RLS, PostGIS geofence, `attendance-check`, leaves, cron, seed (demo tenant "نايل تك" with the people in the designs), pgTAP tests (tenant isolation first). Write `hrapp/docs/BACKEND_API.md`.
2. **Mobile MVP** — `hrapp/PROMPT.md` Part B, phase 1: auth + device binding, location consent, Home (3 states), Verify → Success, offline queue, attendance history + regularization, leaves, notifications, profile, manager approvals + team today. Define the shared models/ARB here.
3. **Dashboard MVP** — `Dashboard/PROMPT.md` phase 1: shell + sidebar, Overview, Employees (+ profile, import, invite), LiveAttendance (Realtime), HRLeaves, Settings (sites/geofences, shifts, leave policies, roles), basic reports, Super Admin tenants. Mirror models/ARB from step 2.
4. **Integration pass** — make every flow in "Live links between apps" pass against the local Supabase with the seed data. Add integration tests where practical (`integration_test` on mobile, widget/integration tests on Dashboard) and a written manual test script `docs/E2E_CHECKLIST.md` in both projects.
5. **Phase 2** in both apps (projects & timesheets, daily report, field visits, monthly evaluation), then **Phase 3** (annual + 360°, billing behind a provider interface, payroll export) — each with its own integration pass.

6. **React web app** — `web/PROMPT.md`: backend changes for web check-in (A-36…), then the React app (W-…): employee portal first, then the HR dashboard and Super Admin. It talks to the same backend and replaces the Flutter `Dashboard/` once it reaches parity.

## Definition of done (every task and step)

- `flutter analyze` clean and tests green in the project you touched; `supabase test db` green for backend changes; theme sync check passes.
- Screens match their `.dc.html` (layout, copy, states: loading / empty / error / offline), in Arabic and English, light and dark.
- No secrets committed; RLS is the security boundary (UI hiding is not security).
- `TASKS.md` and `PROGRESS.md` updated and the task committed.
- Any new decision → `docs/DECISIONS.md` (both projects); anything unclear → ask me, or add it to `docs/OPEN_QUESTIONS.md` with the default you used.

Start with **Step 0**: if `TASKS.md` doesn't exist, create the breakdown, `PROGRESS.md` and git, then show me the summary and wait. If `TASKS.md` exists, follow "Resuming after an interruption".
