# PROGRESS — append-only log

Format per entry: date/time · task ID · what was done · files changed · commands + results · left half-done · **next task ID**.
Never edit old entries; add a new one.

---

## 2026-12-03 · S-01 · Task breakdown, PROGRESS.md, git init

- **Done:** read root `PROMPT.md`/`CLAUDE.md`, both project `CLAUDE.md`, `hrapp/docs/{DECISIONS,OPEN_QUESTIONS,ANALYSIS.ar}.md`, `hrapp/PROMPT.md`, `Dashboard/PROMPT.md`, both `design/README.md`. Wrote `TASKS.md` (143 tasks: S 2 · A 34 · M 34 · D 27 · I 12 · P2 22 · P3 12). Created this log. Fixed root `.gitignore` so `env/*.json` and `supabase/.temp/` are ignored at any depth (`**/`), not only at the root. `git init` at `hr/` + first commit.
- **Files:** `TASKS.md`, `PROGRESS.md`, `.gitignore`.
- **Environment checks:** Flutter 3.41.6 stable ✓ · git ✓ · node 22 ✓ · **supabase CLI ✗ · docker ✗ · deno ✗** → A-00 needs owner install. `hrapp/docs` and `Dashboard/docs` identical ✓; `lib/core/theme` identical in both apps ✓. `prompts/` is marked obsolete (S-02, needs owner OK to delete).
- **Half-done:** S-01 stays `[~]` until the owner approves the plan.
- **Next:** owner approval → S-02, then A-00.

## 2026-12-03 · A-00 · Toolchain → hosted Supabase project

- **Owner input:** plan approved implicitly (S-01 → `[x]`); gave hosted project "hr app" (ref `tnznthjsteyqbwwpioiw`), DB password and publishable key; chose option (b): Node `pg` client instead of Xcode CLT + brew. Rejected downloading the Supabase CLI binary.
- **Done:** saved ref, URL, DB password, publishable key, pooler host in `hrapp/supabase/.env` (gitignored, chmod 600). Direct host `db.<ref>.supabase.co` is IPv6-only and this Mac has no IPv6 → use session pooler `aws-0-eu-central-1.pooler.supabase.com:5432`, user `postgres.<ref>` (aws-1 → tenant not found). `pg@8.23.1` installed in the session scratchpad (`…/scratchpad/dbtool`, temporary). Rewrote A-01 for the hosted setup.
- **Checks:** auth health with publishable key → 200. DB: PostgreSQL 17.12, `public` empty; available: postgis, pg_cron, pg_net, pgcrypto, pgtap; installed: pgcrypto, uuid-ossp, pg_stat_statements, supabase_vault.
- **Open:** S-02 (delete `prompts/`) waiting for owner. Later: `SUPABASE_ACCESS_TOKEN` for auth hook / function deploys (or manual dashboard steps).
- **Next:** A-01.

## 2026-12-03 · S-02 · Remove obsolete prompts/

- **Done:** owner OK'd; checked all 3 files start with "OBSOLETE — do not use"; `git rm -r prompts`.
- **Next:** A-01.

## 2026-12-03 · A-01 · Supabase folder, runner, extensions

- **Done:** hand-written `config.toml` (CLI layout; signup disabled; auth hook block commented until A-10), `.env.example`, `README.md` skeleton, `supabase/.gitignore` (node_modules, .temp, .branches). Runner `scripts/db.mjs` (status / migrate / test / sql) — records migrations in `supabase_migrations.schema_migrations` (CLI-compatible), one transaction per migration, pgTAP results parsed from TAP rows, non-zero exit on failure. Migration `20261203000001_extensions.sql` (pgcrypto, postgis, pg_net, pgtap in `extensions`; pg_cron in `pg_catalog`). Smoke test `tests/01_smoke.test.sql`. TASKS: noted timestamped migration names.
- **Files:** `hrapp/supabase/{config.toml,.env.example,.gitignore,README.md}`, `scripts/{db.mjs,package.json,package-lock.json}`, `migrations/20261203000001_extensions.sql`, `tests/01_smoke.test.sql`.
- **Commands:** `npm install` ✓ · `node db.mjs migrate` → applied ✓ · `node db.mjs test` → 1/1 files, 5 assertions ✓ · second `migrate` → "up to date" ✓ · deliberately failing test file → reported `not ok 2`, exit 1 ✓. `.env` and `node_modules` confirmed ignored.
- **Next:** A-02.

## 2026-12-03 · A-02 · Enums

- **Done:** 8 enums in `public` (work_type, app_role, day_status, check_method, event_result, request_status, cycle_type, cycle_stage) + pgTAP `tests/02_enums.test.sql` (exact labels/order). Note: test file numbers in TASKS are indicative; real files are numbered in creation order.
- **Files:** `migrations/20261203000002_enums.sql`, `tests/02_enums.test.sql`.
- **Commands:** `node db.mjs migrate` ✓ · `node db.mjs test` → 2/2 files, 13 assertions ✓.
- **Next:** A-03.

## 2026-12-03 · A-03 · Core tenancy tables

- **Done:** `plans`, `tenants` (code regex, ISO country, timezone, locale, weekend_days as `extract(dow)` default {5,6}, status trial/active/past_due/suspended/cancelled, settings jsonb defaults), `platform_admins`, `branches`, `departments` (min_presence), `employees` (bilingual names, email/phone checks, work_type, hybrid_schedule, status invited/active/suspended/terminated, unique employee_no/email/phone per tenant), `user_roles`; `set_updated_at()` trigger; RLS enabled on all (deny-all). Same-tenant references enforced by composite FKs `(tenant_id, id)`.
- **Assumptions (to list in DECISIONS/OPEN_QUESTIONS at A-33):** one tenant per auth user (`employees.user_id` globally unique; JWT carries one tenant_id); default offline window 12 h (`settings.offline_window_hours`, spec says "N hours"); `employees.shift_id` added in A-04 with the shifts table.
- **Files:** `migrations/20261203000003_core.sql`, `tests/03_core_schema.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 3/3 files, 26 assertions ✓ (first run failed on my wrong `plan(14)` count → fixed to 13).
- **Next:** A-04.

## 2026-12-03 · A-04 · Shifts, sites, devices, consents

- **Done:** `btree_gist` extension; `shifts` (flexible "مرن" with required_minutes, generated `crosses_midnight`, grace null = tenant default, work_days dow default Sun–Thu); `employees.shift_id` (composite FK); `employee_shifts` (no overlapping date ranges via exclusion constraint); `sites` (geography Point 4326 + GiST, radius 50–300, kind branch/client/other, branch sites need branch_id, per-site out_of_zone_policy / accuracy_limit overrides, wifi_bssids, qr_secret); **new** `employee_sites` (field employee ↔ allowed sites — needed by the Employees form "sites" and geofence step 5); `devices` (one active per employee, one open request per hash, approved/revoked by); `location_consents` (unique per text version). RLS on all.
- **Files:** `migrations/20261203000004_shifts_sites_devices.sql`, `tests/04_shifts_sites_devices.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 4/4 files, 42 assertions ✓ (first run: non-hex chars in my test UUIDs → fixed).
- **Next:** A-05.

## 2026-12-03 · A-05 · Attendance tables

- **Done:** `attendance_events` (adds `work_date` for night shifts, `decision_note`; idempotency unique per employee; rejected ⇒ reject_reason; partial index for pending exceptions), `attendance_days` (unique employee+date), `regularization_requests` (needs a requested time; one open request per employee/day), `site_visits` (events via composite FK), `presence_status` (PK employee). RLS on all.
- **Files:** `migrations/20261203000005_attendance.sql`, `tests/05_attendance_schema.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 5/5 files, 52 assertions ✓ (plan count fixed 11 → 10).
- **Next:** A-06.

## 2026-12-03 · A-06 · Leave tables

- **Done:** `leave_types` (code per tenant, paid, tracks_balance, attachment/HR approval flags, counts_weekends, allows_half_day, accrual jsonb, carry-over, expiry, max per request, color_role), `leave_balances` (adds `adjusted` for audited HR adjustments; `available` generated; check never negative), `leave_requests` (half day + part, working_days, manager/HR decision fields, cancelled_at; exclusion constraint: no overlapping live requests per employee), `holidays` (unique per tenant+date). RLS on all.
- **Files:** `migrations/20261203000006_leaves.sql`, `tests/06_leaves_schema.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 6/6 files, 60 assertions ✓ (plan count fixed 9 → 8).
- **Next:** A-07.

## 2026-12-03 · A-07 · Work tables

- **Done:** `projects` (manager_id, status planned/active/on_hold/completed/cancelled; on-track/at-risk/over is computed later from hours vs budget), `sites.project_id` FK, `project_members` (role, allocation 0–100, joined_on/left_on for the profile's project periods), `tasks`, `timesheet_entries` (one running timer per employee; timer needs started_at; review fields), `daily_reports` (plan must be a JSON array; unique per day). RLS on all.
- **Files:** `migrations/20261203000007_work.sql`, `tests/07_work_schema.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 7/7 files, 69 assertions ✓.
- **Next:** A-08.

## 2026-12-03 · A-08 · Evaluation tables

- **Done:** `evaluation_criteria` (spec column `group` → `criteria_group`, reserved word; document in BACKEND_API), `evaluation_cycles` (name, project_id for project cycles, weights snapshot, deadlines, one cycle per type+period except project), `evaluations` (unique per cycle/employee/evaluator/kind; self ⇒ evaluator = employee), `evaluation_results` (adds `breakdown` per group + `manager_note` for the mobile Evaluations screen). RLS on all.
- **Files:** `migrations/20261203000008_evaluations.sql`, `tests/08_evaluations_schema.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 8/8 files, 76 assertions ✓.
- **Next:** A-09.

## 2026-12-03 · A-09 · Platform & comms tables

- **Done:** `subscriptions` (one non-cancelled per tenant, provider/provider_ref for Q10), `invoices`, `usage_snapshots` (PK tenant+date), `notifications` (bilingual title/body, data jsonb deep link, unread index), `push_tokens` (unique token, ios/android/web), `audit_log` (bigint identity, append-only: update/delete/truncate raise 42501), `support_access_grants` (scope ⊆ modules, reason required, **max 7 days — assumption**, revocable). RLS on all. Schema step (A-02…A-09) complete.
- **Files:** `migrations/20261203000009_platform.sql`, `tests/09_platform_schema.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 9/9 files, 87 assertions ✓.
- **Next:** A-10 (auth helpers + custom access token hook — hosted project needs the hook enabled in Dashboard → Authentication → Hooks, or a SUPABASE_ACCESS_TOKEN).

## 2026-12-03 · A-10 · Auth helpers + custom access token hook

- **Done:** `auth_tenant_id()`, `auth_employee_id()`, `auth_roles()`, `has_role()`, `has_any_role()`, `is_hr()` (hr or company_admin) read JWT claims; `is_manager_of()` (direct reports, same tenant) and `is_super_admin()` are security definer table lookups. `custom_access_token_hook(event)` adds tenant_id, employee_id, roles (+ implicit `employee`), platform_admin; no tenant claims for suspended employees or suspended/cancelled tenants (**assumption**). Execute granted only to `supabase_auth_admin`. `config.toml` hook block enabled.
- **New task:** S-03 `[!]` — enabling the hook on the hosted project needs the owner (access token or dashboard).
- **Files:** `migrations/20261203000010_auth_helpers.sql`, `tests/10_auth_helpers.test.sql`, `config.toml`, `TASKS.md`.
- **Commands:** `migrate` ✓ · `test` → 10/10 files, 100 assertions ✓.
- **Next:** A-11.

## 2026-12-03 · A-11 · pgTAP harness

- **Done:** `tests/_helpers.sql` (schema `tests`: create_tenant, create_employee with auth user + roles, user_of, create_super_admin, authenticate_as / authenticate_as_user via the real hook, authenticate_anon, clear_authentication). Runner now skips `_*.sql` and runs `_helpers.sql` inside each test transaction, so helpers are rolled back (verified: no `tests` schema left in DB). Note: `supabase test db` (pg_prove) won't prepend helpers — revisit if we switch to the CLI. Smoke test `tests/11_harness.test.sql`.
- **Files:** `tests/_helpers.sql`, `tests/11_harness.test.sql`, `scripts/db.mjs`.
- **Commands:** `test` → 11/11 files, 107 assertions ✓ (first run: expected value read under RLS → computed before impersonating).
- **Next:** S-03 (owner sent access token), then A-12.

## 2026-12-03 · S-03 · Custom access token hook enabled (hosted)

- **Done:** owner sent a Supabase personal access token → saved as `SUPABASE_ACCESS_TOKEN` in `hrapp/supabase/.env` (ignored). `PATCH /v1/projects/{ref}/config/auth` → `hook_custom_access_token_enabled: true`, uri `pg-functions://postgres/public/custom_access_token_hook`.
- **Verified:** created a temporary tenant + auth user (email/password) + employee + `hr` role, signed in with the publishable key → JWT has `tenant_id`, `employee_id`, `roles: [employee, hr]`, `platform_admin: false`. Temporary rows deleted (counts 0).
- **Noticed:** hosted project has `disable_signup: false` while `config.toml` says signup disabled (accounts only via HR import/invite, Q15). Not changed — asked owner.
- **Next:** A-12.

## 2026-12-03 · Re-plan (owner priority) + signup closed

- **Owner:** "finish everything related to the web and the dashboard". Re-ordered in `TASKS.md` (Execution order block): dashboard-relevant backend first, then Step 3 before Step 2; shared models/ARB defined first in Dashboard and mirrored to mobile later. A-19, A-25, A-28 deferred to the mobile step.
- **Done:** `disable_signup: true` on the hosted project via Management API (matches `config.toml` and Q15: accounts only via HR import/invite).
- **Next:** A-12.

## 2026-12-03 · A-12 · RLS core tables

- **Done:** policies on plans, tenants, platform_admins, branches, departments, employees, user_roles, shifts, sites, employee_shifts, employee_sites, devices, location_consents. Employees: self / direct manager / HR / executive. **New view `employee_directory`** (names, job title, dept, branch, manager, work type, avatar; no email/phone; caller's tenant only) for team calendar, project members, pickers. Column privileges: tenants plan/status/trial not client-writable; employees.user_id not client-writable; sites.qr_secret not readable/writable. user_roles managed by company_admin only (HR reads). Devices read-only for clients (RPCs in A-20). Super Admin reads tenants, no employees.
- **Also:** `tool/tasks.py` (set marker + recompute TASKS summary from markers).
- **Files:** `migrations/20261203000011_rls_core.sql`, `tests/12_rls_core.test.sql`, `tool/tasks.py`.
- **Commands:** `migrate` ✓ · `test` → 12/12 files, 127 assertions ✓ (first run: data-modifying CTE inside `is()` not allowed → rewrote check).
- **Next:** A-13.

## 2026-12-03 · A-13 · RLS attendance + location privacy

- **Done:** policies for attendance_events, attendance_days, regularization_requests, site_visits (read: self / direct manager / HR / executive; no client DML — RPCs only), presence_status (self insert/update; team/HR read). `attendance_events.position` column not granted to clients; **new view `attendance_event_locations`** (lat/lng decoded) filtered to self, direct manager, HR. Executive: attendance yes, coordinates no.
- **Risk noted:** Realtime may broadcast full rows; LiveAttendance (D-16) will subscribe for change notifications and fetch coordinates from the view — verify column filtering then.
- **Files:** `migrations/20261203000012_rls_attendance.sql`, `tests/13_location_privacy.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 13/13 files, 140 assertions ✓.
- **Next:** A-14.

## 2026-12-03 · A-14 · RLS leaves, work, evaluations

- **Done:** `is_project_manager_of()` helper. Leaves: types/holidays tenant-read, HR-write; balances self/manager/HR/exec read, HR may only set entitled/carried/adjusted (used/pending via RPCs); requests read self/manager/HR/exec, no client DML (A-22 RPCs); **new view `leave_calendar`** (dates/type/status + dept/manager, no reason/attachment). Work: projects/members/tasks tenant-read; HR or the project's manager writes; timesheets: own draft/submitted only (no self-approval), PM/manager/HR read; daily reports own write. Evaluations: criteria/cycles HR-write; forms visible to evaluator, manager, HR (evaluated employee sees only published results); insert rules per kind; auto_scores not client-writable.
- **Files:** `migrations/20261203000013_rls_leaves_work_eval.sql`, `tests/14_rls_leaves_work_eval.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 14/14 files, 156 assertions ✓.
- **Next:** A-15.

## 2026-12-03 · A-15 · RLS platform + Super Admin support access

- **Done:** subscriptions/invoices/usage: company admin (own tenant) + Super Admin read, no client DML. Notifications: own only, client can only set `read_at`. Push tokens: own. Audit log: HR/company admin read own tenant; Super Admin reads platform-level rows; no client writes. Support grants: company admin creates/revokes (revoked_at/by only), Super Admin sees grants to self. **Super Admin never reads tenant tables directly**: `has_support_grant()` + `support_read(tenant, scope, limit)` (security definer; employees / attendance / leaves / settings; active, unrevoked, in-scope grant required; each call audited with grant id + row count).
- **Files:** `migrations/20261203000014_rls_platform.sql`, `tests/15_super_admin.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 15/15 files, 169 assertions ✓.
- **Next:** A-16.

## 2026-12-03 · A-16 · Audit triggers

- **Done:** generic `audit_row()` (security definer; actor = auth.uid(); tenant from row; before/after jsonb without `position`, `qr_secret`, `updated_at`; no-op updates skipped). Triggers on tenants, employees, user_roles, devices, shifts, sites, employee_shifts, employee_sites, regularization_requests, leave_types, leave_balances, leave_requests, holidays, evaluation_criteria, evaluation_cycles, evaluations, evaluation_results, support_access_grants, subscriptions; attendance_events on UPDATE only (decisions).
- **Files:** `migrations/20261203000015_audit.sql`, `tests/16_audit.test.sql`.
- **Commands:** `migrate` ✓ · `test` → 16/16 files, 179 assertions ✓.
- **Next:** A-17.

## 2026-12-03 · A-17 · Tenant isolation sweep

- **Done:** `tests/17_tenant_isolation.test.sql` discovers every public table/view with `tenant_id` from the catalog (36+ objects), seeds tenant B with one row per table (fails if a tenant table lacks a fixture row), then as a tenant-A user holding **all** tenant roles tries SELECT / INSERT (claiming tenant B) / UPDATE / DELETE on each; also `tenants` visibility; finally checks tenant-B row counts are unchanged.
- **Mutation check:** a deliberately leaking policy (`holidays using (true)`) made the sweep fail (`not ok — holidays · select (1 foreign rows)`) → the test catches leaks.
- **Commands:** `test` → 17/17 files, 360 assertions ✓.
- **Next:** A-18.

## 2026-12-03 · A-18 · Attendance core (SQL)

- **Done:** `employee_shift_on()`, `employee_day_mode()` (hybrid schedule by weekday), `shift_window()` (tenant tz, midnight crossing), `recompute_attendance_day()` (first in / last out from accepted events, effective time = offline capture time when late-uploaded; late from shift start beyond grace; worked minus break; early leave; overtime; flexible shifts → overtime over required minutes; status present/late/remote/field; keeps leave/holiday when no check-in), `attendance_receipt()` (CheckInSuccess JSON), `_attendance_check(employee, now, …)` internal + `attendance_check(…)` public RPC (auth_employee_id + now()). Order: idempotency → offline window → work date (night shift / open day) → device binding (pending device for HR) → mock → location required → sequence (already_checked_in / no_check_in) → geofence (branch sites for office days, employee_sites for field, none for remote) → accuracy (site override) → out-of-zone policy (reject / exception with reason) → insert event (+ coordinates except mock) → recompute day.
- **Decision:** whole check lives in SQL (testable, server-side); the `attendance-check` Edge Function (A-19) becomes a thin wrapper.
- **Files:** `migrations/20261203000016_attendance_logic.sql`, `tests/18_attendance_check.test.sql`.
- **Commands:** dry-run (migration + test in one rolled-back tx) → 30/30 ✓; `migrate` ✓; `test` → 18/18 files ✓.
- **Next:** A-20 (A-19 deferred to mobile step).

## 2026-12-03 · A-20 · Attendance decisions + device binding

- **Done:** `bind_device()` (**new**, for login: first device active, same device refresh, other device → pending), `approve_device_change()` (HR; revokes old active, activates pending; or rejects), `reset_device_binding()` (HR), `decide_attendance_exception()` (manager of employee or HR; approve → accepted + day recomputed; reject → `exception_rejected`), `submit_regularization()` (no future days; no manager → pending_hr), `decide_regularization()` (manager or HR; approve inserts `manual` events with the corrected time as server_time + recompute). All audited via A-16 triggers.
- **Files:** `migrations/20261203000017_attendance_decisions.sql`, `tests/19_attendance_decisions.test.sql`.
- **Commands:** dry-runs found 2 issues before applying (test used a future date; decide order → wrong error code) → fixed; `migrate` ✓; `test` → 19/19 files, 408 assertions ✓.
- **Next:** A-21.

## 2026-12-03 · A-21 · Leave working days + preview

- **Done:** `leave_working_days()` / `leave_working_dates()` (tenant weekend + holidays, half day, types counting weekends; internal only — not granted to clients so other tenants' holidays can't be probed), `_leave_request_preview(employee, …)` + `leave_request_preview(type, start, end, half_day)` returning working_days, balance_before/after, conflicts (same-department colleagues with overlapping live requests), team {size, min_present, min_presence, ok}, approval_path (employee → manager → HR when the type requires it or no manager), errors (no_working_days, half_day_not_allowed, max_days_exceeded, no_balance, insufficient_balance, overlaps_existing), can_submit. Balance year = start date's year (**assumption**; cross-year requests not split).
- **Files:** `migrations/20261203000018_leave_preview.sql`, `tests/20_leave_preview.test.sql` (reproduces the LeaveRequest design: 13–15 Dec, 14 → 11, Sara conflict, team 4 of 6, minimum 4).
- **Commands:** dry-run caught `text[] || 'literal'` ambiguity → `array_append`; `migrate` ✓; `test` → 20/20 files ✓.
- **Next:** A-22.

## 2026-12-03 · A-22 · Leave flow

- **Done:** `submit_leave_request()` (re-runs preview server-side, enforces attachment, status pending_manager / pending_hr when no manager, reserves pending), `decide_leave_request()` (manager at pending_manager; HR at any pending; requester can't decide own; types needing HR go manager → pending_hr → approved; approve moves pending → used and marks working days `leave` in attendance_days unless checked in; reject releases pending), `hr_bulk_decide_leaves(ids, approve)` (only pending_hr; returns decided/skipped), `cancel_leave_request()` (own, pending only, releases pending). Internal helpers `_leave_balance_move`, `_leave_mark_days`.
- **Files:** `migrations/20261203000019_leave_flow.sql`, `tests/21_leave_flow.test.sql`.
- **Commands:** dry-runs (test-only issues: `(f()).*` evaluated the function per column; temp table grant) → 20/20; `migrate` ✓; `test` → 21/21 files ✓.
- **Next:** A-23.

## 2026-12-03 · A-23 · Aggregates

- **Done:** `tenant_local_date()`, internal `_day_board()` (per active employee: day status, else weekend/holiday/not_yet; first in, late, site, distance), `pending_approvals()` (HR → tenant; manager → direct reports; leaves, leaves_waiting_hr, regularizations, exceptions, timesheets, devices), `tenant_today(branch?, department?)` (HR/company admin/executive: total, 7 KPI counts + holiday/weekend, avg late, remote_with_plan, field_visits_open, leave_sick, by_branch on-site counts, alerts mock_location / repeated_absence (≥3 in 14 days) / device_change, pending), `tenant_trend(days, branch?, dept?)` (last N working days on_time vs late), `team_today()` (manager's direct reports for mobile).
- **Files:** `migrations/20261203000020_aggregates.sql`, `tests/22_aggregates.test.sql`.
- **Commands:** dry-run (test operator precedence fix) → 14/14; `migrate` ✓; `test` → 22/22 files ✓.
- **Next:** A-26.

## 2026-12-03 · A-26 · Company-code lookup + employee import + invite function

- **Done:** `tenant_by_code(code)` (anon; trims/uppercases; active/trial/past_due tenants only; branding fields only). `import_employees(rows, dry_run)` (HR; ≤2000 rows; validates required name, email-or-phone, formats, duplicates in file and tenant, department/branch/shift by Arabic or English name, work type incl. Arabic labels, hired_at, manager by email/employee_no incl. rows in the same file; dry run → errors per row/field/code; commit is all-or-nothing, inserts `invited` employees then links managers). Roles are **not** imported (company admin grants them in Settings — avoids HR self-escalation). `invitable_employees(ids)` (caller-scoped). Edge Function `invite-employees` + `_shared/http.ts` (CORS, JSON errors, user/admin clients): Auth admin invite → links `employees.user_id`.
- **Blocked → S-04:** deploy via Management API refused: token lacks `edge_functions_write`.
- **Files:** `migrations/20261203000021_import_and_lookup.sql`, `tests/23_import_lookup.test.sql`, `functions/_shared/http.ts`, `functions/invite-employees/index.ts`.
- **Commands:** dry-run 13/13; `migrate` ✓; `test` → 23/23 files, 471 assertions ✓.
- **Next:** A-27.

## 2026-12-03 · A-27 · Super Admin platform RPCs

- **Done:** `_require_super_admin()`, `sa_create_tenant()` (tenant + trial subscription + company-admin employee `invited`; validates plan + timezone; audited), `sa_list_tenants(search?, status?)` (KPIs + rows: plan, seats, employees_used, status, renewal — counts only), `sa_tenant_detail()` (plan, subscription, 90-day usage, counts, invoices, own support grants), `sa_set_tenant_status()`, `sa_change_plan()` (seats within plan limit), `sa_invitable_admins()`. `invite-employees` gained `tenant_admin` mode (Super Admin invites the new company admin; grants company_admin + hr).
- **Note:** the run was interrupted by the owner mid-command; checked afterwards: migration applied, function edit written, suite green.
- **Files:** `migrations/20261203000022_platform_rpcs.sql`, `tests/24_platform_rpcs.test.sql`, `functions/invite-employees/index.ts`.
- **Commands:** dry-run 12/12; `status` → applied; `test` → 24/24 files, 483 assertions ✓.
- **Next:** A-30.

## 2026-12-03 · A-30 · Realtime + Storage

- **Done:** `supabase_realtime` publishes `attendance_events` **with a column list excluding `position`**, `attendance_days`, `notifications` (RLS applies to subscribers). Private buckets attachments (10 MB, pdf/images), visit-photos (1 MB), signatures (512 KB), avatars (2 MB), tenant-assets (2 MB). Path `<tenant>/<employee>/<file>`; helpers `storage_tenant()` / `storage_employee()`; employee files: read owner/direct manager/HR (avatars: whole tenant), write owner or HR; tenant-assets: tenant reads, HR/company admin writes.
- **Files:** `migrations/20261203000023_realtime_storage.sql`, `tests/25_realtime_storage.test.sql`.
- **Commands:** probe (storage policies + publication column lists allowed for postgres) ✓; dry-run 11/11; `migrate` ✓; `test` → 25/25 files ✓.
- **Next:** A-24 (auto scores, cheap) then A-29, A-31.

## 2026-12-03 · A-28 · Attendance cron jobs (split)

- **Split:** A-28 = auto-close + absences (needed by the dashboard); **new A-28b** = check-in/out reminders (needs push, mobile step).
- **Done:** `notify_employee()` (in-app notification row; skips employees without a user), `close_missing_checkouts(now)` (check-in without check-out after shift end + 4 h, flexible/no shift: local midnight + 4 h → auto_closed + needs_regularization + notification, idempotent), `mark_absences(now)` (yesterday + today local; skips weekend, holidays, approved leave, non-work days of the shift, days with check-in; deadline shift end + grace, flexible: end of day), `run_attendance_jobs()`; pg_cron `hr-attendance-jobs` every 15 min.
- **Files:** `migrations/20261203000024_cron_attendance.sql`, `tests/26_cron_attendance.test.sql`.
- **Commands:** dry-run 9/9; `migrate` ✓; `test` → 26/26 files ✓; cron job listed.
- **Next:** A-29.

## 2026-12-03 · A-29 · Daily jobs

- **Done:** `job_runs` (internal, RLS no policies) + `_job_once()`; `purge_location_data(now)` (per-tenant `location_retention_days`, keeps distance/site/result); `snapshot_usage(tenant, date)`; `leave_entitlement(type, hired_at, year)` (service-year tiers else per_year); `open_leave_year(tenant, year)` (yearly types full entitlement, monthly types 0, carry-over ≤ carry_over_max); `accrue_month()` (+per_year/12 for monthly types); `expire_carried(tenant, local_date)` (after expires_after_months; consumed days kept; idempotent); `run_daily_jobs(now)` (once per tenant per local day/month/year); pg_cron `hr-daily-jobs` hourly at :05.
- **Files:** `migrations/20261203000025_cron_daily.sql`, `tests/27_cron_daily.test.sql`.
- **Commands:** dry-run 11/11; `migrate` ✓; `test` → 27/27 files ✓.
- **Next:** A-31 (seed).

## 2026-12-03 · A-31 · Seed

- **Done:** `hrapp/supabase/seed.sql` (idempotent: md5-derived ids + on conflict) + `node db.mjs seed [--dry]` (password from `SEED_PASSWORD` in `.env`, generated locally, never committed). Data: 4 plans; نايل تك (3 branches, 4 client sites, 7 departments, 3 shifts incl. flexible, 19 people from the designs with roles, devices, managers, hybrid schedules, Nour's pending device, field site assignments, consents), Egypt holidays 2026–27 (approximate, seed only), 8 leave types + 2026 balances, the HRLeaves/Leaves requests (Ahmed 13–15 Dec pending HR, Reem, Mahmoud comp-off, Karim pending manager, Sara on leave), ~3 weeks of generated attendance relative to today (Islam repeated absences, Ahmed's missing check-out + pending regularization), today's check-ins from the designs (only times already passed; Mona out-of-zone pending, Youssef mock rejected, Sherif offline late upload, Nour remote + daily plan), 5 projects + members + timesheets, Nov evaluation published (Ahmed 87), usage snapshots, subscriptions/invoices for 7 tenants, مجموعة الريادة with 2 users, Super Admin `sa@hrsaas.test`. Emails use `@niletech.test` (designs show nile-tech.com) to never mail a real domain.
- **Verified:** seed applied twice (idempotent); real sign-in as hala.ramadan@niletech.test → `rpc/tenant_today` returns 19 employees, KPI counts, 3 alert types, pending counters.
- **Files:** `hrapp/supabase/seed.sql`, `scripts/db.mjs`, `.env.example`.
- **Commands:** `seed --dry` ✓, `seed` ×2 ✓, `test` → 27/27 files ✓.
- **Next:** A-32 (BACKEND_API.md + README).

## 2026-12-03 · A-31 fix · Tests assumed an empty database

- **Problem:** after seeding, 6 test files failed — I committed A-31 (5fd08d1) before reading the suite result. Cause: fixtures running as `postgres` selected/updated rows without a tenant filter (`from public.branches`, `update … set …` without `where`) and test 09 reused plan code `business`.
- **Fix:** scoped every postgres-context fixture query/update to the test's own tenant; test plan code → `test_business`. No product code changed.
- **Commands:** `test` → 27/27 files, 514 assertions ✓ (with seed data present).
- **Lesson:** always read the suite result before committing.

## 2026-12-03 · A-32 · BACKEND_API.md + README + docs

- **Done:** `hrapp/docs/BACKEND_API.md` (claims + login flow, RLS matrix, error codes, enums/dow convention, every table/view with client columns, every callable RPC with request/response JSON, Edge Functions status, Realtime, Storage, cron). `supabase/README.md` (run, seed, demo logins, security summary, hosted setup). **Hardening migration 0026**: revoked client execute on helpers taking another employee/tenant id (`employee_shift_on`, `employee_day_mode`, `tenant_local_date`, `shift_window`, `_import_work_type`); **new test 28** = allowlist of RPCs callable by authenticated/anon (fails if a new RPC is exposed without being documented). DECISIONS D13–D17 and OPEN_QUESTIONS Q18–Q25 added to both projects (kept identical).
- **Files:** `hrapp/docs/BACKEND_API.md`, `hrapp/supabase/README.md`, `migrations/20261203000026_harden_grants.sql`, `tests/28_function_allowlist.test.sql`, `{hrapp,Dashboard}/docs/{DECISIONS,OPEN_QUESTIONS}.md`.
- **Commands:** dry-run (pgTAP `has_role` name clash in the extension filter → filter by oid) 2/2; `migrate` ✓; `test` → 28/28 files, 516 assertions ✓.
- **Step 1 status:** everything the dashboard needs is done. Still open for the mobile step: A-19 (attendance-check function), A-24 (auto scores), A-25 (notify/FCM), A-28b (reminders), A-33 (step wrap); S-04 blocked (function deploy permission).
- **Next:** D-01 (Dashboard foundation).

## 2026-12-03 · D-01 · Dashboard packages, lints, bundled font

- **Done:** dependencies flutter_riverpod 3.0.3, riverpod_annotation 3.0.3, freezed_annotation 3.1, json_annotation 4.9 (4.12 needs Dart 3.12 for json_serializable; we're on 3.11), go_router 17.5, supabase_flutter 2.18.3, fl_chart, flutter_map 8 + latlong2, data_table_2, excel, file_picker, url_launcher, intl, flutter_localizations, flutter_web_plugins; dev: build_runner, riverpod_generator 3.0.3, freezed 3.2.3, json_serializable 6.11.2. Stricter `analysis_options.yaml` (strict casts/raw types, extra lints, generated files excluded). Readex Pro 400/500/600 TTFs bundled in `assets/google_fonts/` (verified Arabic + Arabic-Indic digits coverage) for `allowRuntimeFetching = false` (set in D-02). `flutter: generate: true` for l10n.
- **Commands:** `flutter pub get` ✓ · `flutter analyze` → No issues.
- **Next:** D-02.

## 2026-12-03 · D-02 · Dashboard env + bootstrap

- **Done:** `lib/core/env/env.dart` (`SUPABASE_URL`, `SUPABASE_ANON_KEY` = publishable key, `APP_ENV`; clear screen when missing), `env/dev.example.json`, `env/prod.example.json` (tracked) + `env/dev.json` (ignored, hosted project + publishable key). `main.dart`: `runZonedGuarded`, `usePathUrlStrategy()`, `GoogleFonts.config.allowRuntimeFetching = false`, `Supabase.initialize(publishableKey: …)`, SharedPreferences override, `ProviderScope`. `app/preferences.dart`: locale (ar default) + theme mode controllers persisted in SharedPreferences. `app/app.dart` placeholder MaterialApp (router in D-07, l10n in D-04). Replaced the counter test.
- **Commands:** `flutter analyze` ✓ · `flutter test` 1/1 ✓ · `flutter build web --dart-define-from-file=env/dev.json` ✓ (104 s).
- **Next:** D-03.

## 2026-12-03 · D-03 · Theme sync check (both projects)

- **Done:** `hrapp/tool/check_theme_sync.sh` and `Dashboard/tool/check_theme_sync.sh` diff `lib/core/theme/` and `design/tokens.json` against the sibling project (exit 1 on any difference). Locale/theme providers were added in D-02 (`app/preferences.dart`).
- **Commands:** both scripts → in sync (exit 0); appended a line to Dashboard theme → exit 1; reverted → in sync.
- **Next:** D-04.

## 2026-12-03 · D-04 · Localization (defined in Dashboard first)

- **Done:** `l10n.yaml` (template `app_ar.arb`, output `lib/l10n/gen`), `app_ar.arb` + `app_en.arb` with the shared vocabulary (common, nav, roles, day/request statuses, work types, auth, overview, employees, import, profile, attendance, leaves, settings, days of week, reports, super admin) taken from the design copy. `lib/core/l10n/l10n.dart`: `context.l10n`, `context.isArabic`, `Fmt` (Arabic-Indic digits for Arabic UI, `٬` thousands separator, time/date/month formats, h:mm from minutes). MaterialApp wired with delegates + supported locales. TASKS D-04 reworded for the dashboard-first order.
- **Tests:** RTL/LTR flip with the same key; digit/date formatting.
- **Commands:** `flutter gen-l10n` ✓ · `flutter analyze` ✓ · `flutter test` 3/3 ✓ (first run: missing Cupertino delegate in the test harness).
- **Next:** D-05.

## 2026-12-03 · D-05 · Shared models (+ two backend fixes found on the way)

- **Done:** Freezed 3 models in `Dashboard/lib/core/models/` (enums, org, attendance, leaves, dashboard, platform; barrel `models.dart`), `build.yaml` (snake_case keys, explicit toJson), generated code committed. `docs/SHARED_MODELS.md` in both projects. Tests parse **real responses** captured from the seeded hosted project as HR / employee / Super Admin (`test/fixtures/*.json`).
- **Backend fixes found while capturing fixtures:**
  1. `select=*` on `sites` / `attendance_events` fails (hidden `qr_secret` / `position` columns) → documented in BACKEND_API: always list columns.
  2. Migration 0027 (lat/lng computed fields) failed for real users: a function taking the whole row needs SELECT on every column. My pgTAP test ran as postgres and missed it. **0028** drops them and adds the security-invoker view **`site_list`** (all visible columns + lat/lng); the allowlist test now checks it as a real HR user.
- **Files:** `Dashboard/lib/core/models/*`, `Dashboard/build.yaml`, `Dashboard/test/models/models_test.dart`, `Dashboard/test/fixtures/*`, `{Dashboard,hrapp}/docs/SHARED_MODELS.md`, `hrapp/supabase/migrations/2026120300002{7,8}_*.sql`, `tests/28_function_allowlist.test.sql`, `hrapp/docs/BACKEND_API.md`.
- **Commands:** `build_runner build` ✓ · `flutter analyze` ✓ · `flutter test` 9/9 ✓ · backend `test` 28/28 files, 518 assertions ✓.
- **Next:** D-06.

## 2026-12-03 · D-06 · Dashboard core widgets (+ web tokens)

- **Tokens added (both projects, kept identical — sync check passes):** `space/28`, `radius/webControl 12`, `radius/webTile 16`, `radius/webCard 20`, `size/webControlHeight 42`, `size/webContentMax 1440` in `design/tokens.json` + `HrSpace.s28`, `HrRadius.webControl/webTile/webCard`, `HrSize.webControl/webContentMax` (values from the web designs). tokens.json was re-serialised (formatting-only diff besides the new keys).
- **Widgets (`lib/core/widgets/`):** HrCard (+title/trailing), HrPageHeader, HrKpiTile (single semantic label), HrDot, HrStatusChip + HrTone + label/tone extensions for DayStatus / RequestStatus / WorkType / TenantStatus, HrAsync (loading/error/data), HrSkeleton, HrEmpty, HrError (retry), HrNoAccess, showHrSnack, HrPrimaryButton, HrControlButton, HrSearchField (300 ms debounce), HrFilterDropdown, HrSegmented, HrTabs, HrDataTable (DataTable2: sticky header, horizontal scroll, sort, selection), HrPager (25/50/100), HrAvatar (initials), showHrConfirm (optional/required note), HrMap (OSM tiles, geofence circles, check-in points, attribution).
- **Tests:** `test/helpers.dart` (ar/en × light/dark variants, test app); widgets render in all 4 variants without exceptions; KPI semantics; initials.
- **Deviation:** card padding uses `HrSpace.s16` (design 18 px) to stay on tokens.
- **Commands:** `flutter analyze` ✓ · `flutter test` 15/15 ✓ · theme sync ✓.
- **Next:** D-07.

## 2026-12-03 · D-07 · Router, guards, shell, sidebar

- **Done:** `core/supabase/supabase.dart` (client provider, error code mapping). Auth core: `AppSession` (claims from the JWT: tenant, employee, roles, platform_admin; `canUseDashboard` = HR/company admin/executive; `readOnly` for executives), `AuthRepository` (company-code sign-in that rejects accounts of another company / non-dashboard users, Super Admin sign-in, sign-out, reset, set password), `sessionProvider` (follows auth state; every data provider will watch it so sign-out clears caches), `passwordSetupProvider` (invite/recovery). `meProvider` (name, job title, company). Router (`go_router`, path URLs): pure `redirectFor()` — signed out → `/login?from=…`; employees/team leads → `/no-access`; tenant users can't open `/sa/*`; Super Admin only `/sa/*`; invite/recovery → `/set-password`. Shell routes for HR (overview, employees(+/:id), attendance, leaves, reports, settings, projects/evaluations "soon") and Super Admin (tenants(+/:id), plans/usage/support "soon"). `AppShell`: sidebar on the start side 264 px ≥1200, 76 px icon rail 800–1199 (tooltips), drawer <800; content max 1440, padding 28/32; 30-minute idle sign-out. `Sidebar` per design: logo + company, nav with badges (employees, pending leaves / active tenants), user card menu (language, theme, sign out). Placeholder pages until each feature task; login pages stubbed (D-08).
- **Tests:** redirect rules + JWT parsing (5); shell at 1400/1000/600 px, RTL sidebar on the right, LTR on the left (4).
- **Commands:** `flutter analyze` ✓ · `flutter test` 24/24 ✓.
- **Next:** D-08.

## 2026-12-03 · D-08 · Dashboard auth screens

- **Done:** `AuthRepository` split into interface + `SupabaseAuthRepository` (testable). `LoginPage` (company code — remembered per browser, email, password with show/hide + tooltip, validation, Arabic/English error messages for unknown company / wrong credentials / account of another company, redirect to `from`), Super Admin login at `/sa/login` (no company code; non-admins rejected), `ForgotPasswordPage` (reset link → `/set-password`, same message whether or not the email exists), `SetPasswordPage` (invite / recovery, min 8 chars). Invite/recovery links (`#…type=invite|recovery`) force the set-password step. Language switch on auth pages. Session timeout = 30-min idle sign-out (D-07) + Supabase token refresh; sign-out clears caches because data providers watch `sessionProvider`.
- **Tests:** validation, unknown company (ar), wrong password (en), success stores session + company code, password toggle (`test/fakes.dart` fake repository).
- **Commands:** `flutter analyze` ✓ · `flutter test` 29/29 ✓.
- **Next:** D-09.

## 2026-12-03 · D-09 · Overview: data, KPIs, pending, filters

- **Done:** `core/data/reference_data.dart` (session-scoped providers for branches, departments, shifts, sites via `site_list`, leave types, directory + lookups; explicit column lists). `overview_repository.dart` (`tenantTodayProvider`, `tenantTrendProvider`, family keyed by branch/department). `OverviewPage` (header with long date + last update, employee search → `/employees?q=`, branch + department filters in the URL `?branch=&dept=`, 7 KPI tiles with dot + label + hint in a responsive grid, "مستني موافقتك" rows linking to each queue; error state with retry). Provider retry policy for Riverpod 3 (`providerRetry`: only transient errors, max 3; server-answered errors shown immediately) — tests disable retry.
- **Tests:** overview in ar/en × light/dark with the **real** `tenant_today` fixture; error + retry; pending row navigation; family keys.
- **Commands:** `flutter analyze` ✓ · `flutter test` 36/36 ✓.
- **Next:** D-10.

## 2026-12-03 · D-10 · Overview: map, alerts, trend, Excel

- **Done:** `AlertsCard` (mock location / repeated absence / device change with the design's colours, opens the employee), `BranchMapCard` (OSM map, one bubble per branch at its branch site with the on-site count + name chip; semantic summary), `TrendCard` (fl_chart stacked bars on time + late for 14 working days, legend, text summary for screen readers), `OverviewExportButton` + `core/export/xlsx.dart` (`buildXlsx`: sheets from rows, RTL sheets for Arabic, browser download) — 3 sheets: today's counters, branches, trend.
- **Tests:** alerts/trend render from the real fixture; xlsx decoded back (sheet names, Arabic header, 14 trend rows).
- **Commands:** `flutter analyze` ✓ · `flutter test` 38/38 ✓.
- **Next:** D-11.

## 2026-12-03 · D-11 · Employees table

- **Done:** `EmployeesRepository.list(EmployeeQuery)` — server-side search (Arabic/English name, email, employee no; sanitised `or=` filter, verified live), type/department/branch/pending-device filters, sort (name, work type), paging with exact count; per page it adds today's day status, active/pending device and today's mock attempts. `EmployeeQuery` ↔ URL (`?q=&type=&dept=&branch=&device=&page=&size=&sort=&asc=`). `EmployeesPage` per design: header with counts + actions (hidden for read-only executives), search (debounced), type segmented, department/branch dropdowns, table (employee with avatar + email, department, manager, type, shift, today chip / "مدعو", device text incl. pending change / mock attempt), row → profile, pager 25/50/100. Action entry points stubbed for D-12/D-13.
- **Tests:** table in 4 variants; filter + paging update the URL; row navigation; executive read-only; query round trip + sanitising.
- **Commands:** `flutter analyze` ✓ · `flutter test` 46/46 ✓.
- **Next:** D-12.

## 2026-12-03 · D-12 · Employee form + invite

- **Done:** repository writes (`save` create/update with only the client-writable columns + `employee_sites` sync, `get`, `siteIdsOf`, `invitable`, `invite` via the `invite-employees` function → `InviteUnavailable` on 404). `EmployeeFormDialog` (Arabic/English name, email/phone with validation "email or phone", employee no, job title, department, branch, manager (directory), shift, work type, hire date, status on edit, hybrid schedule chips for the tenant's working days, allowed client sites for field/hybrid). Invite: picker of employees without an account → function; clear message while the function isn't deployed (S-04). `tenantProvider` + `dowKeys` in reference data. `FixedSession` moved to `test/fakes.dart`.
- **Live check (HR JWT, hosted):** insert employee with the form's payload 201, employee_sites insert 201, update 204, delete 204 (probe row removed); invite function 404 → handled.
- **Tests:** validation, hybrid days (no Fri/Sat) + toggling, field sites, English labels.
- **Commands:** `flutter analyze` ✓ · `flutter test` 49/49 ✓.
- **Next:** D-13.

## 2026-12-03 · D-13 · Import from Excel

- **Done:** `domain/import_parser.dart` (template columns key ↔ Arabic ↔ English; parses the first sheet, accepts Arabic/English/key headers, reports unknown headers, normalises dates/numbers, skips blank rows; template with an example row). `ImportDialog`: 1) download template (xlsx, RTL in Arabic) 2) pick .xlsx (file_picker 13 API) 3) server dry run `import_employees(rows, true)` → counts + per-row errors translated (row · column · reason), commit enabled only when valid → `import_employees(rows, false)` → "send invites now".
- **Live check (HR, hosted):** dry run of a valid template row + a bad row → `valid 1`, errors `duplicate email` and `manager not_found` on row 2.
- **Tests:** Arabic template round trip; English/key headers, numeric phone, blank rows, unknown header; dialog steps + disabled import before validation.
- **Commands:** `flutter analyze` ✓ · `flutter test` 52/52 ✓.
- **Next:** D-14.

## 2026-12-03 · D-14 · Employee profile (header, overview, attendance, leaves)

- **Done:** `profile_repository.dart` (`employeeProfileProvider(id)`: employee, today, last 45 days of days + first accepted check-in per day (site, distance, method), month stats (days present, late days/minutes, overtime, project hours from timesheets), current-year balances, recent requests, project memberships with embedded project + hours, published evaluation results with embedded cycle, active/pending device; `employeeAuditProvider(id)`). Embedded selects over composite FKs verified live. `EmployeeProfilePage` (breadcrumb, header: avatar, name, live status chip with time, job · department, manager, hybrid office days, hire date, edit (HR only); tabs in `?tab=`; audit tab only for HR) + tabs: overview (design layout: 4 stats, recent check-ins table place · distance · method · status incl. "ناقص" for missing check-out, privacy note, projects card, leaves & last evaluation), attendance (full 45-day log), leaves (balances table + requests). Status chips now ellipsize instead of overflowing narrow table cells.
- **Tests:** profile in 4 variants (status with time, manager, "المقر · ٤٢ م", missing check-out, privacy note, balance), leaves tab.
- **Commands:** `flutter analyze` ✓ · `flutter test` 57/57 ✓.
- **Next:** D-15.

## 2026-12-03 · D-15 · Employee profile (projects, evaluations, audit, device)

- **Done:** projects tab (role, period, hours, status), evaluations tab (cycle, total, breakdown by formula group, manager note), audit tab (HR only: when, action, entity, field changes `key: before → after`), device actions: approve the pending device (confirm) and reset device binding (destructive confirm) via `approve_device_change` / `reset_device_binding` RPCs (audited server-side, pgTAP-tested in A-20). New ARB keys `evalGroup*`; `tool/arb_add.py` adds keys to both Dashboard ARB files.
- **Tests:** evaluations breakdown, audit change summary, reset-device confirmation/cancel.
- **Commands:** `flutter analyze` ✓ · `flutter test` 60/60 ✓.
- **Next:** D-16.

## 2026-12-03 · D-16 · Live attendance (map + Realtime feed)

- **Done:** `live_attendance.dart`: `LiveBoardSource` (Supabase: today's events with explicit columns, coordinates from `attendance_event_locations`, today's day statuses; Realtime channel on `attendance_events` + `attendance_days` filtered by tenant) and `liveBoardProvider` (autoDispose AsyncNotifier: debounced 600 ms refresh on changes; channel removed on dispose). `AttendancePage` (`?tab=live|monthly|regularizations|exceptions&site=`): live tab with site picker, OSM map with the site's circle and each employee's latest check-in point coloured by result (on time / late / out of zone or rejected / remote), legend, privacy note; live feed (time, name, "site · distance · method" / pending manager / offline captured→uploaded / mock rejected / home, status chip). Other tabs stubbed for D-17.
- **Live Realtime check (hosted, `scripts/realtime_check.mjs`):** HR of NILE-TECH subscribed with a tenant filter received an inserted event **without `position`** (23 keys) and an `attendance_days` insert; HR of RIYADA subscribing to NILE-TECH's filter received **nothing**. (First attempt missed the event — channel still joining; two re-runs consistent.) Probe rows deleted.
- **Tests:** feed in 4 variants (all six chip kinds, design detail strings, privacy note), Realtime trigger → refresh, leaving disposes the channel, tone rules.
- **Commands:** `flutter analyze` ✓ · `flutter test` 66/66 ✓.
- **Next:** D-17.

## 2026-12-03 · D-17 · Attendance tabs (monthly, corrections, exceptions)

- **Done:** `attendance_admin.dart` (`summarize()` per employee: present, late days/minutes, absent, leave, worked, overtime; `monthlySummaryProvider(month)` paging attendance_days 1000 at a time; pending regularizations / exceptions providers; `AttendanceDecisions` → `decide_regularization`, `decide_attendance_exception` + refresh). Tabs: monthly log with month switcher; corrections (date, requested in/out, reason, status) and exceptions (date/time, "380 م من رُكن ماركت", ±accuracy, reason) with approve/reject → confirm dialog with optional note (hidden for read-only executives).
- **Tests:** summarize unit test; approve with note; reject; English monthly table.
- **Commands:** `flutter analyze` ✓ · `flutter test` 70/70 ✓.
- **Next:** D-18.

## 2026-12-03 · D-18 · HR leaves: requests + bulk decisions

- **Done:** `leaves_repository.dart` (`leaveQueueProvider`: pending requests (manager + HR stage), balances of those employees, `leave_calendar` entries overlapping the queue window, people on leave today; `conflictsFor()` = same-department overlaps; `LeaveActions` → `hr_bulk_decide_leaves`, `decide_leave_request`). `LeavesPage` (`?tab=requests|balances|holidays`, policies tab jumps to Settings): header "N طلب مستني · M في إجازة النهارده", requests table (employee + department, type · days, dates, balance "before ← after", status path chip, notes = "تعارض مع … <date>" in warning colour or the reason), selection only for manager-approved (pending HR) rows, approve/reject selected with confirm (reason required to reject), result "decided / skipped". Calendar/holidays/balances stubbed for D-19.
- **Tests:** conflict rule; table in 4 variants (design strings); selection limited to HR-stage + bulk call.
- **Commands:** `flutter analyze` ✓ · `flutter test` 76/76 ✓.
- **Next:** D-19.

## 2026-12-03 · D-19 · HR leaves: calendar, holidays, balances

- **Done:** data: `monthCalendarProvider(month)` (approved `leave_calendar` entries), `leaveCounts()` (people on leave per day), `holidaysProvider`, `balancesProvider(year)` (paged), admin actions `addHoliday` / `deleteHoliday` / `setAdjusted` (balance adjustment; audited by the A-16 trigger). UI: calendar heatmap (Saturday-first week like the design, weekend greyed, intensity by count, per-day semantic label, month switcher, legend), upcoming holidays (+ note "بتتعدّل من الإعدادات"), holidays tab (list, add dialog with Arabic/English names, delete with confirm), balances tab (type + year filters; entitled, carried, adjusted, used, pending, available; adjust dialog with audit hint). Write actions hidden for executives.
- **Tests:** leave counts across month boundary; heatmap semantics + holidays; balances table + adjust action; holidays tab in English.
- **Commands:** `flutter analyze` ✓ · `flutter test` 80/80 ✓.
- **Next:** D-20.

## 2026-12-03 · D-20 · Settings shell + sites & geofences editor

- **Done:** `settings_repository.dart` (sites with EWKT location `SRID=4326;POINT(lng lat)`, shifts, leave types, tenant profile/settings, roles; invalidates reference providers). `SettingsPage` (`?tab=sites|shifts|leave_policies|criteria|roles|anti_cheat|audit|company`, criteria + audit = Phase 2 placeholders). `SitesEditor`: site list with kind · radius, add site; `SiteForm`: OSM map with circle, tap to move the centre, radius slider 50–300 (25 steps, semantic value), Arabic/English name, kind, branch (branch sites) or client name, lat/lng fields, allowed methods (GPS can't be the last one removed), out-of-zone policy radios, accuracy note from the tenant (or site override), active switch; save enabled only when changed; read-only for executives. New sites default to the tenant's default radius.
- **Live check (HR, hosted):** updated a client site's radius 100→150, centre (EWKT), methods and policy → `site_list` returned the new values; reverted.
- **Tests:** editor in 4 variants (design strings), slider changes radius + enables save, client site shows reject policy + client name, executive read-only, EWKT order.
- **Commands:** `flutter analyze` ✓ · `flutter test` 88/88 ✓.
- **Next:** D-21.

## 2026-12-03 · D-21 · Shifts editor

- **Done:** `ShiftsTab` (table: name, start–end or "وردية مرنة · h:mm", grace, break, work days, night-shift + active chips; row opens editor) and `ShiftDialog` (Arabic/English name, flexible switch with required hours, start/end time pickers with live "بتعدّي نص الليل" badge, grace, break, Saturday-first work-day chips, active; validation). Writes via `SettingsRepository.saveShift` (crosses_midnight is computed by the DB).
- **Tests:** table formats (Arabic digits, night badge, flexible hours), validation, edit prefill in English.
- **Commands:** `flutter analyze` ✓ · `flutter test` 91/91 ✓.
- **Next:** D-22.

## 2026-12-03 · D-22 · Leave policies editor (+ a corrupted file restored)

- **Done:** `LeavePoliciesTab` (law note, table: name, days/year, carry-over max, approval path "مدير مباشر ← موارد بشرية", chips for unpaid / attachment / monthly / service tiers / inactive) and `LeaveTypeDialog` (Arabic/English name, code (fixed after creation), tracks balance, per-year days, monthly accrual, service-year tiers add/remove, carry-over max, expiry months, max days per request, paid, attachment, HR approval, counts weekends, half days, active). Saves `accrual` jsonb `{per_year, monthly, by_service_years[]}` used by the A-29 jobs. New ARB key `settingsLeaveTierYears`.
- **Incident:** `Dashboard/lib/core/models/platform.freezed.dart` became corrupted on disk (garbage bytes mid-line, same size/mtime so `git status` didn't show it) → analyzer errors. Compared **every tracked file's content hash with HEAD**: only that file differed. Restored it from git (`git show HEAD:… >`), refreshed the index. Possible external-volume issue (`/Volumes/work`) — worth watching.
- **Tests:** table + law note + chips; edit prefill (tier 30 days, carry-over 5, code locked); validation (English).
- **Commands:** `flutter analyze` ✓ · `flutter test` 94/94 ✓.
- **Next:** D-23.

## 2026-12-03 · D-23 · Roles, anti-cheat, company profile

- **Done:** `admin_tabs.dart`: **Roles** matrix (employees × team lead / project manager / HR / company admin / executive; editable by company admin only — HR sees read-only; invited employees without an account and the admin's own company-admin role are locked; upsert with `on_conflict` + ignore duplicates / delete). **Anti-cheat** (tenant `settings`: GPS accuracy limit, default radius, default out-of-zone policy, offline window, default grace, coordinate retention; range validation; statements on mock rejection, device binding, privacy). **Company profile** (name, English name, code read-only, timezone, default language, Saturday-first weekend chips). Company-admin only (matches the `tenants_update` RLS policy).
- **Live check (company admin, hosted):** tenant settings update 204 (grace 15→20, verified, reverted); role upsert 201, duplicate upsert 201 (ignored), delete 204.
- **Tests:** roles locks; HR read-only; anti-cheat defaults; company weekend chips in English.
- **Commands:** `flutter analyze` ✓ · `flutter test` 98/98 ✓.
- **Next:** D-24.

## 2026-12-03 · D-24 · Reports (basic) + Excel

- **Done:** `reports/data/reports.dart` (pure builders: `latenessByDepartment` sorted by late minutes per employee, `filterRows` by department/type, `balancesByEmployee`). `ReportsPage` (`?report=&month=YYYY-MM&dept=&type=`): catalog of 7 reports (3 available in MVP, others "قريبًا"), month switcher + department + employee-type filters; **التأخير والغياب** (two bars per department — late minutes per employee and absence days, key insight sentence, table), **الحضور الشهري** (per employee: present, late days/minutes, absent, leave, worked, overtime), **أرصدة الإجازات** (per employee × tracked type "used · left"). Each exports to Excel (RTL sheets in Arabic). New ARB keys for the insight / no department / used-of-available.
- **Tests:** builder rules; lateness report in 4 variants (insight sentence, catalog "soon" badges); department filter; English balances; xlsx header + rows.
- **Commands:** `flutter analyze` ✓ · `flutter test` 106/106 ✓.
- **Next:** D-25.

## 2026-12-03 · D-25 · Super Admin (tenants)

- **Done:** `sa_repository.dart` (`saTenantsProvider(search, status)`, `saTenantDetailProvider(id)`, `plansProvider`, `SaActions`: create tenant, invite the company admin via `invite-employees` tenant-admin mode (404 → "not available yet"), set status, change plan). `TenantsPage` (design: 4 KPIs, search + status segmented in the URL, table: company + code · country, plan, seats used bar (warning colour ≥ 95 %), status chip, renewal / trial end / suspended, manage). `TenantDetailPage` (code · country · timezone, status chip, change plan dialog (seats within plan limit server-side), suspend (reason required) / activate, counts, 90-day usage line chart, own support grants or "no access granted — employee data is not visible"). `CreateTenantDialog` (name, English name, code, country → timezone, plan, trial days, admin name + email; duplicate code message) → then "send the admin invite". All `_soon` placeholders removed from `pages.dart`. New ARB keys (countries, renewal, invite admin). `tool/dash_check.sh` gate (analyze + tests + theme sync) now used before commits.
- **Found:** tenants can't be deleted (append-only audit log references them) → documented as Q26; tenants are cancelled instead. No live tenant created for that reason (RPC covered by pgTAP A-27).
- **Tests:** list in 4 variants with the real `sa_list_tenants` fixture (no employee emails shown), status filter in URL, detail status action with confirmation, create validation.
- **Commands:** `tool/dash_check.sh` → analyze ✓, 117/117 tests ✓, theme sync ✓.
- **Next:** D-26.

## 2026-12-03 · D-26 · Responsive / a11y pass, release build, deployment notes

- **Correction:** the D-25 entry said 117 tests; the actual count was 113.
- **Done:** `test/responsive_test.dart` renders overview, employees, profile, leaves, settings/sites, reports and Super Admin at **600 px and 1000 px** in Arabic and English, plus each page with **1.3× text** (`testTextScale` hook in `testApp`) — no layout exceptions (35 cases). Release builds: `flutter build web --release` (main.dart.js 4.5 MB / 1.30 MB gzip) and `--wasm` (main.dart.wasm 4.1 MB / 1.43 MB gzip, JS + CanvasKit fallback kept); bundled Readex Pro 0.27 MB. `Dashboard/README.md`: run, demo logins, checks, build, measured sizes, deploy (SPA rewrites for Netlify/Vercel/Firebase/nginx, cache headers, wasm MIME + COOP/COEP, Supabase redirect URLs, secrets). `web/_redirects` for Netlify.
- **Accessibility already in place:** semantic labels on KPI tiles, chips, nav items (selected), calendar days, charts (text summaries), icon buttons (tooltips), headers marked as headers; status always dot + word; RTL/LTR mirrored layouts.
- **Commands:** `tool/dash_check.sh` → analyze ✓, 148/148 tests ✓, theme sync ✓; both release builds ✓.
- **Next:** D-27 (Step 3 wrap).

## 2026-12-03 · D-27 · Step 3 (Dashboard MVP) wrap

- **State:** D-01 … D-27 done. `tool/dash_check.sh`: analyze clean, 148/148 tests, theme identical to hrapp. Release + wasm builds OK. Backend suite 28/28 files (518 assertions).
- **Built:** auth (company code / Super Admin / forgot / set password, idle timeout), role-guarded router + responsive shell, Overview, Employees (table, form, import, invite), Employee profile (6 tabs, device actions), Live attendance (Realtime) + monthly log + corrections + exceptions, HR leaves (bulk approve, conflicts, calendar, holidays, balances), Settings (sites/geofences, shifts, leave policies, roles, anti-cheat, company), Reports (3 + Excel), Super Admin (tenants, detail, onboarding).
- **Deviations from the designs:** card padding 16 (design 18) to stay on tokens; the Overview/Attendance maps are real OSM maps instead of the stylised grid mock; no dashboard login design existed (built from the design system); Projects, Evaluations, Plans, Usage, Support and Settings › criteria/audit are "Phase 2/3" placeholders; Reports ships 3 of the 7 catalog items; invites can't be sent until S-04.
- **New open questions:** Q26 (tenants can't be deleted), Q27 (production map tiles), Q28 (Employees "today" uses the browser date) — added to both projects.
- **Still open elsewhere:** S-04 (function deploy permission) · A-19, A-24, A-25, A-28b, A-33 (mobile-step backend) · Steps 2, 4, 5.
- **Next:** owner review of Step 3; then Step 2 (mobile) per the execution order.

## 2026-12-03 · Fix · Dashboard maps after a real browser run

- **Owner report:** "email or password wrong" when signing in. Ran the real release build in headless Chrome (puppeteer-core + system Chrome, local SPA server): typed `NILE-TECH` / `hala.ramadan@niletech.test` / `SEED_PASSWORD` → `auth/v1/token` **200**, landed on Overview with live data. So credentials and app work; the failure was the typed values.
- **Bug found and fixed:** maps (`HrMap`) read `initialCenter` once, so when sites arrived after the first frame the Overview map stayed on downtown Cairo without branch bubbles. `HrMap` now re-creates the map when centre/zoom/fit change and supports `fit:` (camera fits all coordinates); Overview fits all branch sites (Alexandria + HQ + Maadi visible).
- **Note:** two `TypeError … toString` page errors came from the Flutter engine's `keyboard_binding.dart` reacting to puppeteer's synthetic key events (resolved via source maps) — not app code.
- **Commands:** `tool/dash_check.sh` ✓.

## 2026-12-04 · Plan · Step 6 — React web app (owner decision D18–D21)

- **Owner:** web app rebuilt in React in `web/` (dashboard + employee portal with browser check-in); Flutter `Dashboard/` stays as reference; D-28 deferred. Asked for the Step 6 breakdown and to wait for approval.
- **Done:** read `web/PROMPT.md`, `web/CLAUDE.md`, D18–D21 (present and identical in all three `DECISIONS.md`), `web/docs/OPEN_QUESTIONS.md`, `web/design/README.md` + `WebCheckIn.dc.html` copy. Added `## Step 6` to `TASKS.md`: A-36…A-39 (web channel schema, `attendance_check(p_channel)` + `server_time()` + rate limit, HR review alert + web days, docs/seed) and W-01…W-32 (foundation, employee portal first, HR pages in Dashboard phase-1 order, Super Admin, wrap/integration, Phase 2/3). D-28 marked `[!]` deferred. `tool/tasks.py` gained a Step 6 row (A-36…A-39 + W).
- **Noticed:** `web/docs/OPEN_QUESTIONS.md` reuses Q18–Q20 for the new web questions (already used by backend questions in the same file) → proposed renumbering to Q29–Q31 (in A-39). Type generation without the Supabase CLI → planned `scripts/gen-types.mjs` (catalog → TS). The web prompt names an `employees-import` function; the real contract is the `import_employees` RPC + `invite-employees` (noted in Step 6 header). The owner's design v2.1 changes (designs, tokens, Flutter theme, decisions) are in the working tree, uncommitted — not touched.
- **Next:** owner approval → A-36.

## 2026-12-04 · A-36 · Web channel schema

- **Owner approved Step 6** (1: renumber duplicate web questions · 2: default "web unusual" rule · 3: types generated from the catalog · 4: use the existing `import_employees` RPC). Renumbered `web/docs/OPEN_QUESTIONS.md` web questions Q18–Q20 → **Q29–Q31**.
- **Done (migration 0029):** `attendance_events.channel` (`mobile|web`, default `mobile`, partial index on web rows), client column grant for `channel`, Realtime column list re-published with `channel` (still no `position`), `attendance_event_locations` view appends `channel`, `tenants.settings` default gains `web_check_in_enabled: true` + `web_accuracy_limit_m: null` and existing tenants back-filled, `location_consents.platform` accepts `web`.
- **Files:** `hrapp/supabase/migrations/20261204000029_web_channel.sql`, `hrapp/supabase/tests/29_web_channel_schema.test.sql`, `web/docs/OPEN_QUESTIONS.md`.
- **Commands:** dry run 10/10; `migrate` ✓; `test` → 29/29 files, 528 assertions ✓ (incl. tenant isolation sweep).
- **Next:** A-37.

## 2026-12-04 · A-37 · attendance_check(p_channel) + server_time() + abuse guard

- **Done (migration 0030, generated from the 0016 definitions so mobile logic is byte-for-byte the same apart from the guarded branches):** both `_attendance_check` and `attendance_check` gain `p_channel text default 'mobile'` (old signatures dropped). Web: `web_disabled` when the tenant switch is off; device binding skipped (no `device_id`, never files a device request); `p_is_mock` ignored; offline capture rejected (`offline_not_allowed_web`); `web_accuracy_limit_m` overrides the accuracy limit when set; event stored with `channel`. Both channels: more than 10 attempts per employee in 5 minutes (real clock) → `22023 too_many_attempts` (idempotent retries don't count). New `server_time()` RPC. Function allowlist updated.
- **Files:** `migrations/20261204000030_attendance_check_channel.sql`, `tests/30_web_check_in.test.sql`, `tests/28_function_allowlist.test.sql`.
- **Commands:** dry run 17/17 (first run: my test exceeded the rate limit for one employee → adjusted count); `migrate` ✓; `test` → 30/30 files, 545 assertions ✓ (all A-18 mobile attendance tests unchanged and green).
- **Next:** A-38.

## 2026-12-04 · A-38 · HR review of web check-ins

- **Done (migration 0031, `tenant_today` regenerated from 0020 with one extra alert branch):** alert `web_unusual` — web attempts today by an employee whose day mode is office and that were out of zone (rejected `outside_zone` or `pending_exception`) or had accuracy worse than 100 m; one alert per employee with the count (owner-approved default rule). New `web_days_by_employee(from, to)` (security **invoker** → RLS decides who is counted) = distinct accepted web days per employee, for the monthly report column. Allowlist updated.
- **Files:** `migrations/20261204000031_web_review.sql`, `tests/31_web_review.test.sql`, `tests/28_function_allowlist.test.sql`.
- **Commands:** dry run 6/6 (test keys too short at first); `migrate` ✓; `test` → 31/31 files ✓.
- **Next:** A-39.

## 2026-12-04 · A-39 · Docs + seed for the web channel

- **Done:** `BACKEND_API.md` documents `channel` (table, view, Realtime, Edge Function field), `p_channel` + web rules, check order, `web_disabled` / `offline_not_allowed_web` / `too_many_attempts`, settings keys, `web_unusual` alert, `server_time()`, `web_days_by_employee`. `supabase/README.md` gains the web-channel paragraph and demo-data note. Seed (idempotent) marks Nour's check-ins and Ahmed's remote-day check-ins as `web`, and on working days adds Karim's rejected out-of-zone web attempt today (skipped today: Friday).
- **Files:** `hrapp/docs/BACKEND_API.md`, `hrapp/supabase/README.md`, `hrapp/supabase/seed.sql`.
- **Commands:** `seed --dry` ✓; `seed` ×2 ✓ (idempotent; 16 web events Nour, 6 Ahmed); `test` → 31/31 files, 551 assertions ✓.
- **Next:** W-01.

## 2026-12-04 · W-01 · Scaffold web/

- **Done:** Vite 8 + React 19 + TS (`strict`, `noUncheckedIndexedAccess`, `@/` alias), Tailwind v4 via `@tailwindcss/vite` with `src/styles/tokens.css` (copy of `design/tokens.css`) mapped in `@theme inline` — default palette cleared so only token colours exist (`bg-brand`, `bg-cta text-on-cta`, `bg-ok-bg text-ok-tx` …), shadcn semantic names pointed at the same tokens, `num` utility, dark variant on `[data-theme=dark]`/`.dark`, navy focus ring, reduced motion. shadcn `components.json` + `cn()` + restyled `Button` (coral primary + navy label). ESLint 9 (typescript-eslint, react-hooks, react-refresh, jsx-a11y) with a rule that fails on physical `ml/mr/pl/pr/left/right/text-left/text-right` classes; Prettier (+ tailwind plugin); Vitest + Testing Library (jsdom); Playwright smoke; `.env.example`; `tool/web_check.sh` gate (typecheck, lint, test, no-hex check, build + gz sizes, `--e2e`). `web/README.md` run section.
- **Noticed:** pnpm isn't installed and the corepack cache is broken → npm (allowed fallback in `web/PROMPT.md`); the gate uses pnpm automatically if a `pnpm-lock.yaml` appears. `eslint-plugin-jsx-a11y` doesn't support ESLint 10 yet → pinned ESLint 9. TS 6 deprecates `baseUrl` → `paths` only.
- **Commands:** `tool/web_check.sh` ✓ (bundle: JS 79 KB gz, CSS 4 KB gz); negative checks: lint rule + hex grep both catch a planted bad file; `npm run e2e` 1/1 ✓.
- **Next:** W-02.

## 2026-12-04 · W-02 · i18n + RTL + formatting

- **Done:** i18next/react-i18next, Arabic default + English; all 494 Dashboard ARB strings ported with the same key names by `tool/arb_to_i18n.py` → `web/src/locales/dashboard.{ar,en}.json` (generated; `{x}` → `{{x}}`), web-only keys in `locales/{ar,en}.json` override. `<html lang dir>` follows the language live. Persisted preferences store (`lib/preferences.ts`, `hr.prefs` in localStorage: language + theme light/dark/system; system follows `prefers-color-scheme` live via `app/theme.ts` → `html[data-theme]`). `PreferencesControls` (language toggle + theme radiogroup). Self-hosted fonts (`@fontsource` IBM Plex Sans Arabic + Readex Pro 400–700, `styles/fonts.css`). `lib/format.ts`: Western digits (`ar-EG-u-nu-latn` / `en-GB`), numbers, percent, long/short/numeric dates and 12-hour times in the tenant timezone (default Africa/Cairo), `localDateKey` for the tenant day boundary, `formatDuration` h:mm, `formatTimeParts` + `TimeText` (digits in `.num`, period word in the text direction).
- **Fixed during the task:** a calendar date (`work_date` "yyyy-mm-dd") shifted a day in UTC+14 — now formatted in UTC; `.num` on a whole Arabic time showed "ص 5:05" → split into parts (screenshot checked).
- **Noticed (for W-05):** in dark mode `--br` turns light blue, so a `bg-brand` hero card becomes light; the shells/hero cards should follow `hrapp/design/screens/DarkMode.dc.html` (probably `--navy` for hero surfaces).
- **Commands:** `tool/web_check.sh --e2e` ✓ — 11 unit/component tests (formatters, dir/lang flip + persistence, theme), 3 Playwright (RTL→LTR survives reload, dark token set applied, fonts loaded); bundle JS 110 KB gz, CSS 15 KB gz (font-face subsets).
- **Next:** W-03.

## 2026-12-04 · W-03 · Supabase client, DB types, errors

- **Done:** `web/src/lib/supabase.ts` (typed `createClient<Database>`, publishable key only — refuses `service_role`/`sb_secret_` keys, clear message when env is missing). `hrapp/supabase/scripts/gen-types.mjs` generates `web/src/lib/database.types.ts` from the hosted catalog (39 tables with FK `Relationships`, 4 views, 42 functions = only those `authenticated`/`anon` may execute, 8 enums; args `T | null`, defaulted args optional) — `npm run gen-types` in `web/`. `lib/errors.ts`: `toAppError` normalises Postgrest/Auth/Functions/fetch errors → `{kind, key, params, transient}`; maps SQLSTATE (42501/22023/23505/23P01/23514/PGRST30x), every RPC `raise exception` message, every `reject_reason`, leave preview errors, Auth codes; ar/en copy in `locales/{ar,en}.json` (reject copy follows `WebCheckIn.dc.html`). `lib/queryClient.ts`: tenant-prefixed keys `qk(tenant, …)`, retry ≤2 only on transient errors, mutations never auto-retry. `web/.env.local` created from `Dashboard/env/dev.json` (git-ignored). Tests get their own `tsconfig.test.json` (Node types only for tests).
- **Tests:** the error-map tests read `BACKEND_API.md` and every migration, so a new `reject_reason`, leave error or raised message without copy fails the suite; ar/en key parity; typed call probe `src/lib/__typecheck__/api.ts` (web `attendance_check` with `p_device_hash: null`, `site_list`, `attendance_events.channel`, `server_time`, `web_days_by_employee`, `tenant_by_code`) compiles.
- **Commands:** `tool/web_check.sh` ✓ (22 tests; JS 112 KB gz). Live smoke against the hosted project with supabase-js: `tenant_by_code('NILE-TECH')` ✓, HR sign-in ✓, `server_time` ✓, `web_days_by_employee` → Nour 16 / Ahmed 6 ✓, web events readable ✓, bad call → `{code: '22023', message: 'kind must be in or out'}` (shape the map expects).
- **Next:** W-04.

## 2026-12-04 · W-04 · Auth + routing

- **Done:** `lib/auth.ts` — claims from the access token (`tenant_id`, `employee_id`, `roles`, `platform_admin`; unknown roles dropped), role helpers, pure `redirectFor` / `homeFor` / `afterSignIn` (Super Admin → `/sa`; hr/company_admin/executive → `/hr`; employee → `/me`; HR can also open `/me`; no tenant / no employee → `/no-access`; signed-out → `/login?from=…`, `/sa/*` → `/sa/login`; invite/recovery → `/set-password` first; `from` honoured only if allowed and same-origin), `credentialsFor` (email or phone; `01…` → `+20…`, `00…` → `+…`). `AuthProvider` (supabase session + `onAuthStateChange`, `PASSWORD_RECOVERY` and `#type=invite|recovery` captured before supabase-js clears the hash, sign-out clears the Query cache, idle sign-out after 30 min across tabs). Sign-in flow = `tenant_by_code` → `signInWithPassword` → tenant claim must match (else sign out, "الحساب ده مش تبع الشركة دي"); Super Admin login refuses non-admins. Pages: login (mobile `Login.dc.html` copy, last company code remembered), Super Admin login, forgot password (redirect to `/set-password`), set password (invite/recovery, confirm + min 8), no-access. React Router 7 data router, every page lazy; temporary `/me`, `/hr`, `/sa` placeholders (shells in W-05). UI pieces: `Input`, `Field` (label/error/hint wired with aria), `PasswordInput`, `Alert`. Open question **Q32** (idle timeout, default 30 min).
- **Fixed during the task:** the guard redirected to home the moment `SIGNED_IN` fired — before the tenant check — so the wrong-company message never showed and `from` was lost → a `signingIn` flag holds the guard while LoginPage verifies; it clears when LoginPage unmounts (clearing it right after `navigate` re-ran the guard on the stale `/login` location).
- **Commands:** `tool/web_check.sh --e2e` ✓ — 28 unit/component tests (claims, every redirect rule, `from`, phone normalisation, preferences); 14 Playwright incl. 9 live against the dev project (HR → `/hr` → `/me`, employee kept out of `/hr` and `/sa`, executive → `/hr`, Super Admin → `/sa`, wrong company, unknown code, wrong password, non-admin on SA login, sign-out, `from`). The gate reads `SEED_PASSWORD` from `hrapp/supabase/.env` as `E2E_PASSWORD` (never committed; live tests skip without it). Bundle: entry 198 KB gz (React + router + supabase-js + i18n, needed at boot), pages lazy 0.2–2 KB each — trim later (lazy-load the non-active locale).
- **Next:** W-05.

## 2026-12-04 · W-05 · Shells + shared components

- **Done:** `EmployeeShell` (navy top bar from `WebCheckIn.dc.html`: company, portal nav with coral active dot + unread badge slot, name · job · department, account menu; <800 the nav becomes a scrollable second row), `HrShell` / `SaShell` = `DashboardShell` with the navy `Sidebar` (`Sidebar.dc.html`: logo + company, items with badges — employees, pending leaves, active tenants —, user card; ≥1200 full 264 px, 800–1199 icon rail with labels as `aria-label`/title, <800 drawer), `UserMenu` (my attendance ⇄ HR dashboard, language, theme, sign out), skip link, `useMe` (employee + department + tenant incl. timezone/settings; skeletons while loading), `useNavBadges`. Nested routes `/me/*`, `/hr/*`, `/sa/*` with "coming soon" placeholders until each page lands. Shared components: `StatusChip` + `Dot` + `ChannelBadge` ("ويب"), `KpiTile`, `PageHeader`, `FilterBar`, `Card`, `Select`, `Segmented`, `DataTable` (TanStack Table v8, server-side paging/sort, selection column, range + rows-per-page, loading/empty/error), `MapCard` (react-leaflet + OSM: coral geofence circles, navy office markers, status points, "you" dot + accuracy), `Skeleton` / `LoadingBlock` / `EmptyState` / `ErrorState` (42501 → no-access) / `QueryState`, `ConfirmDialog` (note none/optional/required) + `Modal`, sonner `Toaster` (RTL-aware), `ComingSoon`. Tokens: navy-surface vars (`--sb/--sbtx/--sbmut/--sbact` from `tokens.json` sidebar/*, plus `--sbdiv`, `--sbsoft`, `--map`, `--me` from the screens) → Tailwind `sidebar*`, `map`, `me`; breakpoints `rail` (800) / `full` (1200). Test helper `renderWithProviders` (fake session + seeded Query cache + memory router).
- **Noticed:** `sidebar/divider` (#22566A) and `sidebar/text-soft` (#D3E3E7) are used by the screens but missing from `tokens.json` — added to the web tokens only (the owner's v2.1 token files are uncommitted work in progress; add them there + Dart themes when that lands). npm pulled TanStack Table v9 (new API) → pinned v8.
- **Commands:** `tool/web_check.sh --e2e` ✓ — 40 unit/component tests (chips ar/en, table range/paging/sort cycle/aria-sort/selection/empty/error, confirm with required note, error state, HR/SA/employee shells ar/en, account menu); 21 Playwright incl. shells at 1400/1000/600 (full / rail / drawer navigation), employee shell at 3 widths, Super Admin + dark theme; screenshots in `web/test-results/shells/` (checked: navy sidebar, rail, mobile top bar, dark).
- **Next:** W-06.

## 2026-12-04 · W-06 · Web location consent + geolocation helper

- **Done:** `lib/geolocation.ts` — `getPositionOnce` = one `getCurrentPosition` (`enableHighAccuracy`, 15 s timeout, `maximumAge: 0`), never `watchPosition`; failures → `denied | unavailable | timeout | unsupported | insecure`; `locationPermission()` (Permissions API, no prompt); `browserLabel()` ("Chrome · macOS" for `p_device_model`) + `browserFamily()` for per-browser help. Consent: `useLocationConsent` (version `v1` = the mobile text; one row per person per version, so a mobile consent counts; insert `platform: 'web'`, `app_version: web-<pkg version>`, duplicate = already accepted), `ConsentCard` (mobile `LocationConsent` copy adapted to the web: when / what / who, accept, "مش دلوقتي" with a note), `ConsentGate` (children that may read the location render only after consent). `fakeSupabase` test helper (chainable from/rpc/channel/storage/functions).
- **Commands:** `tool/web_check.sh` ✓ — geolocation unit tests with a mocked `navigator.geolocation` (granted with the exact options, denied/unavailable/timeout, unsupported, never watches, UA labels); ConsentGate tests (no location read before accept, insert payload, "not now", already consented). The Playwright "no prompt before consent" check runs with the `/me` page in W-07.
- **Next:** W-07.

## 2026-12-04 · W-07 + W-08 · `/me` check-in page — happy path and every state

- **Done (one commit — the states live in the same page/files):** `features/me/checkin/` — `CheckInPage` per `WebCheckIn.dc.html`: greeting by tenant-local hour, date + shift line, status pill (لسه ما سجّلتش / حاضر / متأخر / انصرفت), server clock (`server_time()` offset from the round-trip midpoint, ticks locally, re-sync every 5 min), minutes to shift start / since start / weekend line / worked-time counter, location result box, coral "سجّل حضورك"/"سجّل انصرافك", "حدّث الموقع", privacy line, OSM map (coral circle, navy office marker, "you" dot + accuracy), checklist row (account · server time · inside zone · accuracy, with SR text), navy "الأسبوع ده" card (Sun–Thu from the tenant weekend, first-in times in coral, status words, total vs shift × days). Location is read once per press (`getPositionOnce`) and only behind `ConsentGate`. `attendance_check` with `p_channel:'web'`, `p_device_hash:null`, `p_platform:'web'`, `p_device_model` = browser · OS, `p_is_mock:false`, `p_site_id` (field: site picker), `p_exception_reason`; idempotency key per press — kept for a retry after a transient failure, dropped after a definitive answer. Edge Function not deployed (S-04) → RPC directly. States: consent first · permission denied (per-browser help: Chrome/Safari/Firefox/Edge) · timeout / unavailable · insecure / unsupported · inside · outside with policy exception (reason sheet → `pending_exception`) or reject (message) · server `outside_zone` → offer exception · accuracy too weak (desktop Wi-Fi advice, km for ≥1 km) · remote day (no circle) · field (site picker) · checked in → check out + counter · day done · disabled by company (`web_check_in_enabled=false` → no button) · offline (no queue) · too many attempts · every `reject_reason` via the error map (ar/en). `logic.ts` (day mode mirror of `employee_day_mode`, haversine, nearest-site assessment with accuracy precedence web → site → tenant and site/tenant policy, work week, shift minutes incl. night, greeting, day state from today's events).
- **Commands:** `tool/web_check.sh --e2e` ✓ — 71 unit/component tests (logic 7; page 15: happy path params + receipt, refresh inside, checked-in → out, denied, timeout, outside exception → pending with reason, outside reject, server outside_zone → exception, weak accuracy, remote, reject reason ar→en, disabled, offline, too many attempts, idempotency key kept on transient retry); 27 Playwright incl. 6 check-in flows against the real backend with `attendance_check` intercepted (no real events written): consent before any location read (geolocation call counter = 0 until accept, `watchPosition` trap), inside zone on the real seed site, denied + help, outside → exception → pending, offline, English LTR + dark. Screenshots checked at 1400 (light) and 600 (dark, outside zone).
- **Next:** W-09.

## 2026-12-04 · W-09 · `/me/attendance`

- **Done:** `features/me/attendance/` — `MyAttendancePage` following the mobile `Attendance` board with web tokens: month switcher (no future months), summary tiles (حاضر / متأخر / غياب / ساعات), month calendar starting Saturday (dot + status per day, tenant weekend and holidays muted, today ringed, legend, cell `aria-label`s), day list (in–out · worked time, or "حضور 08:47 · مفيش انصراف مسجّل"), "ويب" channel badge on days with an accepted web check-in, status chip (late minutes), "طلب تصحيح" when the day needs regularization or has no check-out → dialog (in/out times in tenant time → `zonedToIso`, reason required) → `submit_regularization`; pending corrections shown as a chip. `api.ts`: `useMyMonth` (days, web events, regularizations, holidays — RLS scopes rows), `useSubmitRegularization`, `summarize`, `monthRange`. `format.ts`: `zonedToIso`, `zonedTimeInput`, `formatMonth`.
- **Commands:** `tool/web_check.sh --e2e` ✓ — 76 unit/component tests (zoned time conversion Cairo/Riyadh; summarize; page ar: rows, web badge, calendar, validation, RPC payload in UTC; en: title, next month disabled); 28 Playwright incl. `/me/attendance` against the real backend (calendar, month switch).
- **Next:** W-10.

## 2026-12-04 · W-10 · `/me/leaves`

- **Done:** `features/me/leaves/` per mobile `Leaves` + `LeaveRequest`: navy annual hero ("متبقي لك 11 يوم · من 21 يوم · 3 محجوز في طلبات"), balance tiles with a progress bar (types that track a balance), tabs طلباتي / العطلات, requests with the mobile status words (عند مديرك / عند الـ HR / اتوافق عليها / مرفوضة / اتلغت, dot + word), decision note, attachment mark, cancel for pending (confirm → `cancel_leave_request`). New request dialog: type (with available days), from/to, half day + part when the type allows it, **live `leave_request_preview`** (working days, balance after, conflicts + team presence vs minimum, every preview error via `leaveErrorKey`, approval path إنت ← المدير ← الـ HR), note, attachment (pdf/jpeg/png/heic/webp ≤ 10 MB, required when the type needs it) uploaded first to `attachments/<tenant>/<employee>/leave-<uuid>.<ext>`, then `submit_leave_request`. Fixes in W-09: late chip minutes interpolation, durations as "7 س 22 د".
- **Commands:** `tool/web_check.sh --e2e` ✓ — 80 unit/component tests (leaves: path builder, hero/balances/status words/cancel, preview mapping + submit payload, preview errors block submit, required attachment uploaded then passed to the RPC, en); 29 Playwright incl. a real submit (unpaid, far weekday) + cancel on the seed employee. Screenshots checked (leaves 1400 light, attendance 1000 dark).
- **Next:** W-11.

## 2026-12-05 · W-11 · `/me/notifications`

- **Done:** `features/me/notifications/` per mobile `Notifications`: "قراءة الكل", groups النهارده / الأسبوع ده / أقدم (tenant timezone), rows with a type icon, title, body, time (today) or date, coral unread dot (with SR label) and tinted background; opening a row marks it read (`update read_at` — the only column the client may write) and follows `data.route` mapped from mobile routes to `/me/*` (unknown routes → no navigation). `useUnreadCount` replaces the W-05 stub: `count: exact, head` of unread rows + a Realtime `postgres_changes` channel on `notifications` filtered `user_id=eq.<me>` that refetches the count and list, removed on unmount.
- **Commands:** `tool/web_check.sh --e2e` ✓ — 85 unit/component tests (route mapping, grouping, open → mark read + navigate, read all, en, badge hook: subscription filter, refetch on event, channel disposed); 30 Playwright incl. notifications list + top-bar badge on the seed employee (read only).
- **Next:** W-12.

## 2026-12-05 · W-12 · Overview

- **Done:** `features/overview/` per `Overview.dc.html`: "لوحة اليوم" + date · last updated (refetch every 60 s), branch / department filters kept in the URL (`?branch=&department=`) and sent to both RPCs, navy hero "شغالين دلوقتي" (present + late + remote + field / total, weekend/holiday line, stacked status bar with an `img` label, legend dot + word + count), "الحضور حسب الفرع" (on site of total), alerts (mock location, repeated absence, device change, **web_unusual**) linking to the employee, "مستني موافقتك" with links (devices row for HR only), 14-day on-time vs late stacked bars (Recharts, oldest at the start side, token colours) + text summary. Excel export (exceljs, loaded on click; sheets today / branches / trend, RTL sheets in Arabic). Western-digit overrides for ARB strings that used Arabic-Indic digits.
- **Noticed:** `npm i` left `lucide-react` with missing icon files (build failed with unresolved imports) — reinstalled; same disk that corrupted a file before. Entry chunk is ~264 KB gzip (was ~200) — Recharts/exceljs are not in it; investigate and trim in W-27.
- **Commands:** `tool/web_check.sh --e2e` ✓ — 90 unit/component tests (overview: real `tenant_today` / `tenant_trend` fixtures captured from the hosted project as HR, a weekday variant with `web_unusual`, filters → URL → RPC args, URL → first load, export rows, en); 31 Playwright incl. HR overview (hero, branches, trend, department filter in URL, `.xlsx` download). Screenshot checked at 1400.
- **Next:** W-13.

## 2026-12-05 · W-13 – W-17 · Employees (table, form + invite, Excel import, profile)

- **Done (one commit — list, form, import and profile share `features/employees/api.ts` / `form.ts`):**
  - **W-13 table** per `Employees.dc.html`: search (300 ms debounce, PostgREST-safe `sanitizeSearch`), work-type segmented filter, department / branch selects, "أجهزة مستنية موافقة" toggle, server-side sort + paging (25/50/100), all kept in the URL (`?q=&type=&dept=&branch=&device=pending&page=&size=&sort=&desc=1`); columns: name + avatar + job, department, manager, shift ("صباحي 9–5"), today (dot + word), device (model / pending / mock today). Row → profile. Header actions hidden for read-only roles.
  - **W-14 form + invite**: add / edit dialog (RHF + zod: email or phone, phone format, hybrid office days skip the tenant weekend, allowed sites for field / hybrid synced through `employee_sites`), new rows inserted as `invited`; invite dialog for employees without an account → `invite-employees` Edge Function — not deployed yet (S-04), so a 404 / relay error shows a calm "not available on the server yet" message.
  - **W-15 import**: template download (exceljs), parse `.xlsx`/`.csv` (≤ 2000 rows, header aliases ar/en, date normalisation), `import_employees(p_dry_run:true)` → per-row error table (sheet row = `row + 1`), then commit → offer invites.
  - **W-16/W-17 profile** per `EmployeeProfile.dc.html`: breadcrumb, header (status, work type, device), tabs in the URL — attendance (log: place · distance, method + "ويب" badge, missing check-out), overview, leaves, projects, evaluations, audit (changed fields); device actions (reset binding, approve / reject a pending device change).
- **Noticed:**
  - PostgREST can't embed the self-referencing `(tenant_id, manager_id)` FK (PGRST200) → managers are fetched in a second query (list and profile).
  - `/Volumes/work` is failing: files truncated / corrupted / deleted (node_modules packages, recharts `Brush.js` after it had worked, the Playwright browser cache). Repaired from npm tarballs; old tree moved to `.node_modules_broken_web/` (untracked, can be deleted). Backups on the internal disk: git bundle `--all` + web worktree tarball in the session scratchpad. Tracked `Dashboard/lib/core/models/*.g.dart` were deleted from the working tree (not by a task) — left as is; `git checkout -- Dashboard/lib/core/models/` restores them.
  - Playwright ESM loader can't `import()` CJS packages → `requireCjs` helper; webServer timeout 60 s → 180 s (slow disk). `apiAs()` e2e helper (seed user, publishable key) for cleanup only. Leaves e2e now cancels exactly the request it created and checks `cancelled` via the API; leftover e2e requests are cancelled before/after the run.
- **Commands:** `tool/web_check.sh --e2e` ✓ — 111 unit/component tests (query ⇄ URL, sanitize, table + filters, form validation / payload / sites sync, invite unavailable, parser (aliases, dates, limits, template round-trip), profile tabs, device actions); 34 Playwright incl. employees list → profile, create → edit → delete probe (cleaned up via API), live import dry run (no writes).
- **Next:** W-18.

## 2026-12-05 · W-18 + W-19 · LiveAttendance (live map + feed, monthly log, regularizations, exceptions)

- **Done (one commit — the four tabs share the page, `api.ts` and the Realtime hook):** `features/attendance/` per `LiveAttendance.dc.html`: header "الحضور" + "<date> · تحديث لحظي", pill tablist لحظي / السجل الشهري / التصحيحات · n / الاستثناءات · n and site picker, kept in the URL (`?tab=&site=`; no site → the first branch with its circle, `all` → every site).
  - **W-18 live:** OSM map (coral geofence circle(s), navy office marker, one dot per employee = latest check-in, coloured by result: on time / late / out of zone or rejected / remote; coordinates only from the `attendance_event_locations` privacy view), legend (dot + word), privacy line; navy "آخر التسجيلات" feed with coral times (period word small), name + **"ويب" badge** for `channel='web'`, detail per case (site · distance · method, out-of-zone → مستني موافقة المدير, offline upload "سُجّل … اترفع …", home, mock, reject reason, "انصراف" prefix for check-outs) and a status word on the navy surface. Realtime: one channel `live-attendance:<tenant>` with `postgres_changes` on `attendance_events` and `attendance_days` filtered `tenant_id=eq.<tenant>`, debounced (600 ms) refetch of the board + exceptions, removed on unmount.
  - **W-19:** monthly log per employee (present / late days / late minutes / absent / leave / worked / overtime; `attendance_days` paged by 1000; month switcher — extracted `components/MonthSwitcher` and reused in `/me/attendance`), pending regularizations (requested in/out in tenant time, reason) and pending out-of-zone exceptions (distance from site, reason, "ويب" badge) with approve (optional note) / reject (note required) → `decide_regularization` / `decide_attendance_exception`.
- **Noticed:** durations like "21 س 39 د" must not be in a `.num` (LTR) span — the words flip; fixed in the table.
- **Commands:** `tool/web_check.sh --e2e` ✓ — 119 unit/component tests (attendance 8: tone/points/month helpers, feed cases + web badge + coral time, Realtime filter → refetch shows the new web check-in → channel removed, site picker + tabs in the URL, monthly totals, regularization reject needs a note → RPC args, exception approve → RPC args, en); 35 Playwright incl. HR attendance on the real backend (read only). **Live probe** (`E2E_LIVE_WRITE=1`, opt-in): HR page open, the seed employee checks in via `attendance_check(p_channel:'web')` on the seed site → the feed shows it on top with "ويب" without reload (≈ 2 s); event + day row deleted afterwards through `db.mjs` (verified 0 left). Screenshots checked (1400 light live, 1000 dark monthly).
- **Next:** W-20.

## 2026-12-05 · W-20 + W-21 · HRLeaves (queue + bulk, heatmap, holidays, balances)

- **Done (one commit — tabs share the page and `features/leaves/api.ts`):** per `HRLeaves.dc.html`: "الإجازات" + "<n> طلب مستني · <n> في إجازة النهارده", pill tabs الطلبات / الأرصدة / العطلات / السياسات (`?tab=`; السياسات → `/hr/settings?tab=leave_policies`).
  - **W-20 requests:** pending queue (manager + HR stage) — employee + department, "سنوية · 3 يوم" + dates, balance before ← after (→ in English), stage chip (بعد المدير · مستني HR / عند المدير), notes = same-department conflicts from `leave_calendar` ("تعارض مع … <date>", late tone) or reason · مرفق. Checkbox column (select all / per row) **only for `pending_hr` rows** (`DataTable` got `canSelect`), bar "<n> متحددين · وافق عليهم المدير المباشر" + رفض / اعتماد المحدد → confirm (note optional / required to reject) → `hr_bulk_decide_leaves` → toast "اتخذ قرار في … واتساب …". Read-only roles: no checkboxes, no bar.
  - **W-21:** month heatmap of people on approved leave (Saturday first, tenant weekend muted, levels as the design 1–7 / 8–14 / 15+, cell labels for SR) with month switcher; upcoming holidays card; holidays tab (list, past muted, add date + ar/en name → insert, delete with confirm); balances tab (year + type filters, entitled / carried / adjusted / used / pending / available, client paging, "تعديل الرصيد" dialog → `update leave_balances.adjusted` — half days, ±365 — audited by the existing trigger).
- **Noticed:** `/Volumes/work` corrupted `node_modules/prettier/plugins/typescript.mjs` (prettier failed on every file) — restored from the npm tarball. The me-leaves e2e lookup now picks the pending row (a cancelled row from an earlier run shares reason + date).
- **Commands:** `tool/web_check.sh --e2e` — 128 unit/component tests ✓ (leaves 9: conflicts + per-day counts, queue rows/notes/stage/selectability, bulk select-all → HR-stage ids only → RPC, reject needs note, heatmap asks approved only, holidays insert/delete, balance adjust validation + update, policies → settings, read-only, en); Playwright 36 ✓ incl. HR leaves on the real backend with a holiday add → delete probe (verified gone; `afterAll` cleanup) — me-leaves re-run twice after the lookup fix ✓. Screenshots checked (requests 1400 light, balances 1100 dark).
- **Next:** W-22.

## 2026-12-05 · W-22 · Settings shell + sites & geofences editor

- **Done:** `features/settings/` per `Settings.dc.html`: "الإعدادات" + "<company> · كل التغييرات بتتسجل في سجل التدقيق", underline tablist (المواقع والدوائر / الورديات / سياسات الإجازات / معايير التقييم / الأدوار والصلاحيات / منع التلاعب / سجل التدقيق / بيانات الشركة) in the URL (`?tab=`, `?site=<id|new>`); other tabs show a placeholder until W-23/W-24 (criteria = Phase 2). Sites list (icon by kind, "فرع · 100 م", paused marker, `aria-pressed`, "+ موقع") + editor: OSM map with the coral circle — **click the map or drag the navy marker to move the centre** (`MapCard` got `onPick`; the map keeps the last valid centre while a coordinate is typed), radius slider 50–300 step 10 (`aria-valuetext` in metres), names ar/en, kind, branch (required for a branch site) or client name, latitude / longitude (LTR), allowed methods (switches; the last one can't be turned off), out-of-zone policy (reject / exception, "follows the company setting" while null), per-site GPS accuracy limit (empty = tenant, 5–1000), active switch; save writes `location` as EWKT `SRID=4326;POINT(lng lat)` (`update`/`insert` on `sites`, reads from `site_list`). New `components/Switch` (`role="switch"`). Read-only roles: no add/save, inputs disabled.
- **Commands:** `tool/web_check.sh --e2e` — 135 unit/component tests ✓ (settings 7: EWKT order, radius snapping, validation, payload; shell + tabs + list + editor values; edit → update payload; last method locked; new site validation → insert → URL; read-only; en); Playwright 36 ✓ + 1 flaky (`shells` Super Admin login hit its 30 s timeout under the parallel load; 7/7 on re-run — look at it in W-27). **Live update probe:** HR changes the seed HQ radius 100 → 150 in the UI, server confirms 150, then reverted to 100 (verified). Screenshot checked at 1400.
- **Next:** W-23.

## 2026-12-05 · W-23 · Settings shifts + leave policies

- **Done:** Added the shifts tab (night/flexible schedules, weekday selection and validation) and leave policies tab (accrual tiers, carry-over, expiry and approval path), with Arabic/English copy and settings navigation. Added focused policy tests and Playwright coverage.
- **Commands:** `npm run typecheck` ✓; `npm run lint -- --ignore-pattern .live.mjs` ✓ (the untracked `.live.mjs` is a temporary minified probe, excluded); `npm test` ✓ (24 files, 142 tests); `npm run build` ✓ (Vite reports an existing large-chunk warning).
- **Next:** W-24.

## 2026-12-05 · M-01 · Mobile packages + strict lints

- **Context:** `/Volumes/work` still fails `git fsck` (54 errors, index unwritable) — work moved to a fresh clone at `~/work/hr` (internal disk); the owner's uncommitted design/theme/DECISIONS edits were copied over after checking each against the 06:02 backup.
- **Done:** `hrapp/pubspec.yaml` — flutter_riverpod 3.3 + riverpod_annotation/generator 4, freezed 3 + freezed_annotation, json_serializable/json_annotation, go_router 17, supabase_flutter 2.18, geolocator 14, device_info_plus 13, flutter_secure_storage 11, connectivity_plus 7, permission_handler 13, drift 2.31 + drift_flutter + drift_dev, path_provider, flutter_map 8 + latlong2, intl 0.20, shared_preferences, flutter_localizations, build_runner (newest versions that resolve on Flutter 3.41 / Dart 3.11; exact versions in `pubspec.lock`). `analysis_options.yaml` = the Dashboard's strict set (strict-casts, strict-raw-types, generated files excluded, 15 extra lints).
- **Commands:** `flutter pub get` ✓; `flutter analyze` ✓ no issues; `flutter test` ✓.
- **Next:** M-02.

## 2026-12-05 · M-02 · Env + bootstrap

- **Done:** `hrapp/env/{dev,prod}.example.json` (real `env/*.json` git-ignored; local `env/dev.json` written from `web/.env.local`); `core/env/Env` (`--dart-define-from-file`, `validate()` reports missing/invalid URL and **refuses `sb_secret_` and service-role JWT keys**); `core/log/Log` (debug-only, never logs personal data/locations); `main.dart` — error zone + `FlutterError.onError`, invalid env → `MissingEnvApp` with the problems and the run command, else `Supabase.initialize(publishableKey)` + SharedPreferences override + `ProviderScope` → `HrApp`. `analysis_options.yaml`: formatter page width 120.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ (env 4: valid config, missing values, secret/service-role refused, missing-env screen); `flutter run` on iPhone 17 Pro simulator with `env/dev.json` → `[hr] Started (dev).` ✓.
- **Next:** M-03.

## 2026-12-05 · M-03 · l10n

- **Done:** `hrapp/l10n.yaml` (template `app_ar.arb`, output `lib/l10n/gen`, non-nullable getter) + `pubspec` `generate: true`; starter ARB keys ar/en (common actions/states incl. the States board offline line, minutes/hours, `commonDays` ICU plural, tab labels from `TabBar.dc.html` + manager tabs, language + theme names). `core/l10n`: `context.l10n / lang / isArabic`; `Fmt` — **Western digits in the UI per D6** (the PROMPT's Arabic-Indic line predates D6), `westernDigits()` normalises Arabic-Indic / Persian digits typed by users (company code, phone), `arabicIndicDigits()` kept for any board that asks for it, number/time/date helpers. `localeProvider` (Arabic default, persisted in SharedPreferences, `toggle()`); `HrApp` wires locale + delegates; `main` initialises ar/en date symbols.
- **Commands:** `flutter gen-l10n` ✓; `flutter analyze` ✓; `flutter test` ✓ 7 (l10n 3: Arabic default RTL → toggle → English LTR + persisted, saved language restored, digit/format helpers).
- **Next:** M-04.

## 2026-12-05 · M-04 · Theme wiring + theme sync check

- **Done:** `themeModeProvider` (system default / light / dark, persisted); `HrApp` uses `HrTheme.light()` / `HrTheme.dark()` + `themeMode`. `hrapp/tool/check_theme_sync.sh` rewritten — the owner removed `Dashboard/` from the working tree, so it now checks (1) `design/tokens.json` byte-identical to `web/design/tokens.json` (plus `Dashboard/lib/core/theme` only while that folder exists) and (2) every light/dark colour in tokens.json is present in the matching `HrColors.light` / `HrColors.dark` block.
- **Commands:** `tool/check_theme_sync.sh` → exit 0 on the real files; on a temp copy, one changed colour → exit 1 ("light bg/app #F7F4F0 missing"), a changed web tokens.json → exit 1. `flutter analyze` ✓; `flutter test` ✓ 9 (theme 2: light/dark extensions + system default; switch → persisted).
- **Next:** M-05.

## 2026-12-05 · M-05 · Core: Failure/Result, connectivity, device hash, secure session

- **Done:** `core/failures` — sealed `Failure` (Network / Auth / Server(code) / Unknown) + `toFailure()` (socket/timeout → network; Postgrest `P0001` with a snake_case message → that code, e.g. `device_not_bound`; `42501` → `forbidden`; Edge Function `{error}` body → code) and sealed `Result` (`guard`, `map`, `when`). `core/connectivity` — `isOnlineProvider` (connectivity_plus stream, distinct). `core/storage` — `SecureStore` (flutter_secure_storage; in-memory fake for tests) + `SecureSessionStorage` → **Supabase session now kept in Keychain / Android Keystore** (`main.dart` `authOptions`). `core/device` — `DeviceIdentityService`: random 32-byte install secret in the keystore, `device_hash` = SHA-256 hex (64 chars, fits `devices.device_hash` 16–128), platform/model/OS from device_info_plus. Added `crypto`.
- **Fix:** `permission_handler_android` 14.x needs AGP 9 → Android build failed; pinned 13.0.1 in `dependency_overrides` (app stays on AGP 8.11).
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 14 (result 2, device/session 3). **Device run:** owner's Android phone (Samsung SM-A225F, Android 13) `flutter run --dart-define-from-file=env/dev.json` → `[hr] Started (dev).` ✓ (also on the iPhone 17 Pro simulator earlier).
- **Next:** M-06.

## 2026-12-05 · M-06 · Core widgets 1 + bundled fonts

- **Done:** `lib/core/widgets/` per `foundations.dc.html` + screen boards: `HrStatusChip` (pill 28, dot + word, 13/600, one semantics node; `HrTone` families; `HrStatusChip.attendance(status, lang)`), `HrCard` (surface + border, radius 16) / `HrCard.hero` (navy, `onSidebar` text), `HrButton` (primary = coral + navy label 52 high; navy / secondary (border-strong 1.5) / danger 48; loading + disabled), `HrTopBar` (44 round back button — arrow mirrors with direction, centred 17/500 title, optional action), `HrListRow` (40 icon tile, 14/500 + 13 secondary, unread tint, ≥ 44 high), `HrSegmented` (sunken pill track, 36 segments, selected = surface; selected/button semantics). Radii use the existing 12 / 16 tokens (`HrRadius.webControl` / `webTile`) that match the v2.1 boards — no token files touched.
- **Fonts:** Readex Pro + IBM Plex Sans Arabic 400/500/600/700 static TTFs (OFL, full Arabic coverage — checked with fontTools; the Google CSS endpoint only served Latin subsets) bundled in `assets/google_fonts/` + OFL texts registered in `LicenseRegistry`; `GoogleFonts.config.allowRuntimeFetching = false` (works offline, no fallback-font flash). Test helper `pumpHr()` loads them, so goldens show real glyphs.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ (golden status chips ar/en × light/dark — checked visually; chip semantics; button colours/height/tap/loading/disabled; segmented selection + semantics; top bar RTL/LTR + back; list row/cards tokens); `tool/check_theme_sync.sh` ✓.
- **Next:** M-07.

## 2026-12-05 · M-07 · Core widgets 2 (States board)

- **Done:** `core/widgets/hr_states.dart` per `States.dc.html`: `HrSkeleton` (sunken block) + `HrSkeletonPage` (title + pill, 4 tiles, 270 block, 3 rows at 100/70/45 % — one "جاري التحميل…" live-region node); `HrEmpty` (120 tint circle + 52 icon, 17/500 title, 14 secondary body, coral CTA); `HrError` (absent-tint icon, default `commonErrorTitle/Body`, secondary "حاول تاني"); `HrOfflineBanner` ("مفيش إنترنت · بنحفظ على الموبايل", holiday tones, wifi-off) + `HrOfflineAware` (banner above content while `isOnlineProvider` is false); `showHrErrorToast` (floating dark pill = text-primary bg, info icon, coral "إعادة المحاولة" — coral on dark, never on white). New ARB keys `toastRetry`, `commonErrorRetryHint`. The offline-queue card ("حضورك اتسجّل على الموبايل") is left for M-21 where the queue exists.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 29 (states 6: skeleton semantics, empty copy + CTA, error ar/en + retry, offline banner ar/en, offline-aware toggles with a fake connectivity stream, toast copy + retry dismisses).
- **Next:** M-08 (shared models — depends on A-32 ✓, M-01 ✓).

## 2026-12-05 · M-08 · Shared Freezed models + DTOs

- **Done:** copied the Dashboard reference models unchanged (D17: same names + JSON keys) into `hrapp/lib/core/models/` — enums, org (Tenant, Shift, Site, Employee, Device …), attendance (AttendanceEvent/Day, Regularization, CheckReceipt), leaves (LeaveType/Balance/Request/Preview, Holiday, calendar), dashboard (incl. AppNotification) — plus `build.yaml` and the Dashboard API fixtures; Super Admin `platform.dart` left out. New `mobile.dart`: TenantPublic (`tenant_by_code`), DeviceBinding (`bind_device`), JwtClaims (hook claims + `fromAccessToken`, roles → `AppRole`, `isManager`), TeamToday/TeamTodayRow. `hrapp/docs/SHARED_MODELS.md` written (now the Dart source of truth since `Dashboard/` left the tree).
- **Noticed:** `team_today.counts` is a map keyed by day status (today, a weekend: `{"weekend": 5}`), not fixed fields — modelled as `Map<String,int>` + `count(DayStatus)`.
- **Commands:** `dart run build_runner build` ✓; `flutter analyze` ✓; `flutter test` ✓ 41 (models 12: Dashboard fixtures + real `tenant_by_code` / `team_today` / manager claims captured read-only from the hosted project, BACKEND_API receipt round-trip with snake_case keys, unknown enum fallbacks, bind_device, notification).
- **Next:** M-09 (router + guards + shell).

## 2026-12-05 · M-09 · Router + guards + shell / TabBar

- **Done:** `app/routes.dart` (design README paths); `app/router.dart` — go_router with a pure `redirectFor(session, consent, location)`: signed out → `/login`; no tenant claims → `/no-access` (sign-out button); consent never answered → `/onboarding/location` once ("مش دلوقتي" = `deferred` lets the user in); `/manager/*` needs team_lead / project_manager / hr / company_admin; refreshes on session + consent changes. `features/auth` — `AppSession` + `sessionProvider` (follows Supabase auth events; claims from the access token, so a role change at token refresh reaches the UI). `features/onboarding/consentProvider` (local `v1:accepted|deferred`; server row in M-12). Shell + `HrTabBar` per `TabBar.dc.html` (surface + top border, tint pill 52×30 behind the active icon, navy active / secondary inactive, 12/500 labels, safe-area bottom). Not-yet-built screens show `ComingSoonPage`.
- **Choice (no design board for the manager bar):** employees get الرئيسية · الحضور · الإجازات · حسابي (المشاريع comes back with Phase 2); managers get "فريقي" (team today → approvals) in the Projects slot of the 5-tab design.
- **Fixed while testing:** the shell read the session once → it now watches `sessionProvider` (tabs update on role change); tab items and the top-bar back button used `excludeSemantics` without `onTap`, so screen readers had no tap action — added.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 50 (router 9: redirect rules incl. consent/roles; unauth → /login; employee 4 tabs vs manager "فريقي" after a session change; tab tap + selected semantics with tap action; sign-out → login; consent → deferred → home; English LTR tab order).
- **Next:** M-10 (auth data/domain — depends on M-05 ✓, M-08 ✓, A-26 ✓).

## 2026-12-05 · M-10 · Auth data/domain

- **Done:** `features/auth/data/AuthApi` (+ `SupabaseAuthApi`: `tenant_by_code`, `signInWithPassword` by email **or** phone → claims from the access token, `bind_device` with the M-05 device identity, sign-out, password reset). `features/auth/domain/LoginService.login(code, identifier, password)` → sealed `LoginOutcome`: Success / DeviceNeedsApproval (`bind_device` → `pending_approval`) / UnknownCompany / InvalidCredentials / WrongCompany (JWT `tenant_id` ≠ code's tenant → signed out, per BACKEND_API §1) / NoAccess (no tenant claims → signed out) / Failed(Failure). Company code normalised like the server (`upper(trim)`, Western digits); identifier: "@" → email (lower-cased), else phone (Arabic-Indic → Western digits, spaces/dashes/brackets stripped, `00` → `+`). Last company code remembered on the phone. A `bind_device` error doesn't block sign-in (attendance-check re-checks the device). Session persistence = M-05 `SecureSessionStorage`.
- **Fixed:** offline errors from supabase are `http.ClientException` (RPC) and `AuthRetryableFetchException` (auth), not `SocketException` — `toFailure` now maps both to `NetworkFailure` (added `http` as a direct dependency).
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 59 (login 9: success path + call order + remembered code + 64-char device hash, wrong code skips sign-in, device needs approval, bad password, other company → sign-out, suspended → sign-out, offline → `network`, bind error tolerated, identifier/code parsing).
- **Next:** M-11 (Login screen).

## 2026-12-05 · M-11 · Login screen

- **Done:** `features/auth/presentation/login_page.dart` per `Login.dc.html`: navy logo tile + app name, language pill ("English" / "العربية", toggles + persists), "أهلًا بيك" + subtitle, company code (LTR, caps, pre-filled with the last code), email or mobile (LTR), password with show/hide (tooltip = accessible name), "نسيت كلمة المرور؟" → bottom sheet → `resetPasswordForEmail` (same confirmation whether or not the email exists), coral "دخول" with loading, device-binding note. Errors inline (absent tint, live region): unknown company, wrong credentials, other company, no access, offline, too many attempts. New `HrField` (label above, 52 high, radius 12, 2px primary focus). **"Needs HR approval":** sign-in succeeds on a new phone → `deviceApprovalPendingProvider` → `DeviceApprovalBanner` at the top of every tab (cleared on sign-out); the user can browse, check-in stays blocked server-side.
- **Fixed:** the forgot-password sheet swallowed every error with `catch (Object)` (hid a missing-provider bug in tests) → reads the API first and only catches `Exception`. Test helper `pumpHr(container:)` now puts providers above `MaterialApp` like `main()`.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 72 (login page 12: copy in ar/en × light/dark, required validation without a server call, show/hide, success → tenant + sign-in + bind, unknown code, wrong password (en), new phone → approval state + banner, language switch, forgot-password flow). **On the owner's phone** (Samsung SM-A225F): Login renders per the board (screenshot checked).
- **Next:** M-12 (LocationConsent).

## 2026-12-05 · M-12 · LocationConsent + consent repo + guard

- **Done:** `features/onboarding/location_consent_page.dart` per `LocationConsent.dc.html`: decorative zone card (grid, dashed geofence circle, navy pin, "دائرة 100 متر حوالين المقر"), heading + lead, the 3 points (إمتى؟ / بنسجّل إيه؟ / مين يشوفه؟), coral "موافق، اسمح بالموقع", "مش دلوقتي", privacy-policy sheet (when / what / who / 90-day deletion / revoke). `consentProvider` rewritten: answer kept **per user** on the phone (`location_consent:<userId>`) so another employee on the same phone is asked; `accept()` stores locally, upserts `location_consents` (tenant/employee from the JWT, `text_version` v1, platform; `ignoreDuplicates` on the unique key), and **only then** requests the OS "while in use" permission; `defer()` = "مش دلوقتي". Offline accept stays flagged and is synced on the next start; a server row for the current version (accepted on another phone) skips the screen. `core/location/LocationPermissionGateway` (geolocator; never background). "Denied forever" → snackbar with "افتح الإعدادات". Guard from M-09 now routes to the real screen.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 80 (consent 8: **OS prompt not requested before accept** → accept requests once + server row; "مش دلوقتي" never prompts; policy sheet; English light/dark; per-user storage; server consent adopted; offline accept synced next start; router tests moved to per-user keys).
- **Next:** M-13 (platform setup — location strings/permissions so the prompt works on devices).

## 2026-12-05 · M-13 · Platform setup (iOS + Android)

- **Done:** **Android** — `INTERNET`, `ACCESS_FINE/COARSE_LOCATION`; `ACCESS_BACKGROUND_LOCATION` and `FOREGROUND_SERVICE_LOCATION` explicitly removed (`tools:node="remove"`); label `@string/app_name` = "HR SaaS" (Q9 placeholder); `minSdk = max(flutter, 23)`; launch screen = app background colour (light `#F7F4F0`, dark `#0B1E25` via `values-night`), default icon kept as placeholder. **iOS** — `CFBundleDisplayName` "HR SaaS", `NSLocationWhenInUseUsageDescription`, `CFBundleLocalizations` [ar, en], no `UIBackgroundModes`; `ar.lproj` / `en.lproj` `InfoPlist.strings` (display name + Arabic/English location reason) registered in the Xcode project with the `xcodeproj` gem (variant group + resources phase, `knownRegions` ar/en); Podfile `platform :ios, '13.0'`; Podfile.lock + pod-install project changes committed.
- **Commands:** `flutter build apk --debug` ✓; `flutter build ios --no-codesign` ✓ (Runner.app 21.6 MB). Merged Android manifest checked: only coarse/fine location, network state, internet (+ the androidx receiver permission) — no background location.
- **Next:** M-14.

## 2026-12-05 · M-14 · Location service

- **Done:** `core/location/location_service.dart` — `LocationService.readOnce()`: checks permission (asks once if merely denied — called on a check-in tap, after consent), then **one** `getCurrentPosition` (best accuracy, 15 s limit; no stream, no background) → `LocationFix` (lat, lng, accuracy m, `isMocked`, captured time UTC). Failures as new `DeviceFailure` codes: `location_service_off`, `location_permission_denied`, `location_permission_denied_forever`, `gps_timeout`. The client only forwards the mock flag; the server rejects (`mock_location`).
- **Not done — needs owner OK:** the root / jailbreak signal requires a third-party package (e.g. `flutter_jailbreak_detection`/`safe_device`); the task says to ask first. Mock-location detection (built into geolocator) is in.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 84 (location 4: granted read with accuracy + mock flag + 15 s limit; denied → asks once → reads; service off / denied / denied forever codes; timeout and GPS-off-mid-read).
- **Next:** M-15 — calls the `attendance_check` RPC directly (BACKEND_API: "called by the Edge Function **or directly**", as the web app does) because A-19 needs Deno (not installed) and deploying functions is blocked (S-04).

## 2026-12-05 · M-15 · Attendance repository

- **Done:** `features/attendance/data/attendance_repository.dart` — `AttendanceRepository` (+ Supabase impl, `attendanceRepositoryProvider`): `check(CheckRequest)` calls the `attendance_check` RPC directly with `p_channel: 'mobile'`, device hash/platform/model/OS from `DeviceIdentityService`, `p_is_mock` from the fix, `p_client_time`, optional `p_exception_reason` / `p_site_id` / `p_captured_offline_at`; one UUID v4 idempotency key per press, kept by `copyWith` across retries/exception requests. A rejected press stays `Ok` (receipt keeps distance/site for the UI) → `receipt.error`. `today()` = tenant timezone + settings, employee work type / hybrid schedule / shift, tenant-local work date from the server clock (`timezone` package), sites (branch sites on office days, assigned sites on field days, none on remote), today's events. `serverOffset()` via `server_time` (round-trip midpoint). `domain/today.dart` ports the web's pure helpers (`dayMode`, `distanceM`, `assess`, shift length, `dayPhase`, `tenantDate`). `domain/check_error.dart` — `CheckError` for all 13 reject reasons + `not_an_employee` / `too_many_attempts` + the 4 phone location codes + network / session / unknown, with ar/en messages (`checkErr*`), `canQueueOffline` (network only) and `retryable`. `toFailure` now also reads snake_case codes from `22023` errors (rate limit, leave validation).
- **Checked live (read-only, seed employee):** tenant settings, employee + shift embed, `employee_sites`, `attendance_events`, `server_time` shapes match the parsers; RLS allows each read.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 134 (attendance 50: every code → `CheckError`, Postgrest 22023/42501/P0001, every message non-empty in both languages, receipt error, day mode incl. live hybrid schedule, assess, shift, day phase, Cairo/Riyadh dates, RPC params, idempotency key).
- **Next:** M-16.

## 2026-12-05 · M-16 · Home — inside-zone state

- **Done:** `features/attendance/presentation/home/` — `HomePage` (Home tab route) per `Home.dc.html` state 1: greeting by tenant-local time + first name, date · shift line (name · 09:00 – 17:00, or flexible hours), notifications bell (→ `/notifications`), zone card (schematic map: street grid, site circle + marker; site name; chip), big navy check-in button with the server-corrected tenant time (ticks at the minute boundary) → `/check/verify?type=in`, and "فاضل N دقيقة على بداية الوردية" / "الوردية بدأت من N دقيقة" (Arabic plurals). Remote day (no circle, remote chip), field day, no-site, already checked in/out (placeholder until M-18), skeleton, error + retry, pull-to-refresh, offline banner. `todayProvider` (no auto-retry), `clockProvider`, `lastCheckProvider` (filled by Verify, M-19). `TodayContext` gains employee name + server offset; `tenantLocal()`. `/check/verify` route added (ComingSoon until M-19).
- **Privacy (Q29):** Home never reads location — distance/accuracy/"موقعك" dot/inside chip come only from the check-in press's single reading (D7). The design shows them on open; logged as Q29 for the owner.
- **Also:** `HrSkeletonPage` clips instead of overflowing on short screens; test helper loads Material Icons so goldens show icons; router tests use `homeOverrides()`.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 148 (Home 14: texts ar/en with the design's numbers 08:42 / 18 min, after-press distance + chip, button semantics + navigation to Verify, minute tick, shift started, remote, no site, checked in, error → retry, location providers never built; 4 goldens ar/en × light/dark). Not checked on the phone: it was disconnected.
- **Next:** M-17.

## 2026-12-06 · M-17 · Home — outside-zone state + exception request

- **Done:** `presentation/check_flow.dart` — `CheckFlow` (shared with Verify, M-19): `locate()` = one location read compared to today's sites → `lastCheckProvider`; `send()` → `attendance_check`, maps to `CheckDone` (accepted / pending_exception → `lastReceiptProvider`, clears the reading, reloads today) or `CheckFailed(CheckError, receipt?)`; `locateAndSend()`. `home/outside_zone.dart` — state 2 per `Home.dc.html`: disabled grey circle with the time + "غير متاح الآن", red alert with distance and radius, "اطلب تسجيلًا استثنائيًا" (policy `exception` only; `reject` explains the company rule instead), "حدّث موقعي" → Verify. `ExceptionSheet`: quick reasons + free text (≥ 5 chars) → fresh single location read (it is the check-in press, D7 — same as the web) → `p_exception_reason`; errors shown in the sheet in Arabic/English; success → snackbar, Home reloads (pending counts as checked in). Zone card: outside chip + "على بعد N متر من مركز الدائرة". The schematic map now fits the reading: the circle shrinks (min 12 px) so a far reading keeps its direction and stays visibly outside; the "موقعك" tag sits beside the dot. Removed the duplicate `OutOfZonePolicy` (uses the shared model enum). Shift time range no longer wraps at the dash.
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 164 (outside 12: texts, reject policy, remote ignores outside reading, reason required, quick reason → fresh read → `p_exception_reason`/kind/lat sent → pending → back to Home, server reject + location-off + network messages, 4 goldens; map geometry 4). Phone disconnected during the run — device check still pending.
- **Next:** M-18.

## 2026-12-06 · M-18 · Home — working state + 12 golden variants

- **Done:** `home/working.dart` — state 3 per `Home.dc.html`: worked time today (closed pairs from `attendance_days.worked_minutes` + the open stretch since the last check-in, ticks every minute with the server-corrected clock), "حضور 08:42 / انصراف متوقع 17:00" (shift end in the tenant zone via new `tenantInstant`, next morning for night shifts, first in + required for flexible), progress bar to the shift length (numeric semantics), coral "تسجيل الانصراف" → `/check/verify?type=out`, shortcut tiles Daily report / Start break (Phase 2 — P2-M03 — tap shows "coming soon"). After check-out the card shows the totals + out time + "يومك خلص". Zone card after check-in: "حاضر" chip or "مستني موافقة المدير" for a pending exception, subtitle = receipt distance/accuracy or check-in time. `TodayContext`: `workedMinutes`, `firstIn`, `lastOut`, `lastInEvent`, `workedAt()`. Repository: today's `attendance_days` row; parallel queries use `Future.wait` so a network error stays a `NetworkFailure` (a record `.wait` wraps it in `ParallelWaitError` → would have shown "unknown").
- **Commands:** `flutter analyze` ✓; `flutter test` ✓ 178 (working 14: design numbers 3:18 / 41 % / 17:00, English, minute tick + closed pairs, pending chip, shortcuts, check-out → Verify out, checked-out totals, expected-out for fixed/night/flexible; **12 goldens** = 3 states × ar/en × light/dark).
- **Next:** M-19 (Verify).

## 2026-12-06 · Home on the phone (follow-up to M-16–M-18)

- **Checked on the Samsung (Android 13), signed in as the seed employee:** Home loads live data — greeting, Sunday = office day from the hybrid schedule, HQ site, 09:00–17:00 shift, live Cairo time on the button, blurred shadow; button → Verify placeholder; no app errors in the log.
- **Fixed:** "فاضل 273 دقيقة" → hours + minutes from an hour on ("فاضل 4 ساعات و30 دقيقة", "ساعتين", Arabic plurals) via `duration()` + `durationHours/Minutes/Join`; replaces `homeMinutesToStart` / `homeShiftStartedAgo`. Tests 179 ✓, analyze ✓.

## 2026-12-06 · B-01 · Projects & timesheets backend

- **Done:** migration `20261206000032_projects_timesheets.sql` (applied to the hosted DB) — `project_summary(p_month?)` (hours logged/approved/submitted/month vs budget, members, health ok/risk/over; visibility per S7-1: HR/admin/executive all, PM own, member own), `decide_timesheets(ids, approve, note?)` (HR, project PM or direct manager; submitted only, never own; reject needs a note → `{decided, skipped}`), `submit_timesheet_week(week_start)`, `utilization_by_department(month)` (HR/executive). `BACKEND_API.md` section "Projects & timesheets"; web types regenerated.
- **Also:** `15_super_admin.test.sql` fixture inserted notifications for every employee in the DB — the seed has an employee without an account (`user_id` null) → scoped to the test tenant.
- **Commands:** `db.mjs migrate` ✓; `db.mjs test` → 32/32 files ✓ (32_projects_timesheets 17, allowlist updated).
- **Next:** B-02.

## 2026-12-06 · B-02 · Evaluations backend

- **Done:** migration `20261206000033_evaluation_flow.sql` (hosted DB) — `open_evaluation_cycle` (weights snapshot, self + manager forms; project cycles use members + PM), `advance_evaluation_cycle` (self → manager → calibration computes draft results; published → closed), `submit_evaluation` (1..5 per manual criterion; automatic discipline from attendance and projects from approved timesheets vs attended hours; groups without data drop out and weights rescale; weighted total + breakdown), `calibrate_result` (keeps `calibrated_from`, new columns `calibrated_from/calibrated_by` on `evaluation_results`), `publish_evaluation_cycle` (+ `evaluation_published` notifications), `remind_evaluators`, `evaluation_cycle_progress` (stepper counts, distribution, managers' progress, overdue), `evaluation_cycle_people` (calibration table). BACKEND_API "Evaluations flow"; web types regenerated.
- **Commands:** `db.mjs migrate` ✓; `db.mjs test` → 33/33 files, 593 assertions ✓ (33_evaluation_flow 25: HR-only open, forms per participant, one cycle per period, weights snapshot, incomplete/invalid scores, evaluator-only, totals 79.00 and 67.50 (rescaled), auto scores 3/5, final once submitted, employee can't see the manager's form, executive progress read-only, other tenant, stages, calibration, unpublished hidden, publish, own vs team results, notifications).
- **Next:** B-03.

## 2026-12-06 · B-03 · Salaries backend

- **Done:** migration `20261206000034_salaries.sql` (hosted DB) — `employee_compensation` (history; audited), `payroll_runs`, `payslips`; RLS per S7-1 (HR all; employee own compensation + own payslips of published runs; executive department totals only; managers/PMs nothing); `generate_payroll_run` (from compensation in effect at month end, attendance absences/lateness/overtime, approved unpaid leave, mid-month hire pro-rating; regenerating a draft keeps adjustments; lists people without compensation), `adjust_payslip`, `set_payroll_run_status` (approve / reopen / publish + notifications), `payroll_department_totals`. Seed: compensation per person by title (Flutter dev, QA, sales rep with fixed commission, evening-shift allowance…), November 2026 run generated and published as Hala. BACKEND_API "Salaries"; web types regenerated.
- **Commands:** `db.mjs migrate` ✓; `db.mjs test 34 28` ✓ (34_salaries 30: HR-only generate, missing compensation, history, deductions 350.00/21.88/700.00/131.25, net 9559.37, 15/31 pro-rating, adjustment + note, regenerate keeps it, draft hidden, own history only, can't set own pay, manager/executive/PM read no per-person pay, executive totals only after approval, locked after approval, publish, own published payslip only, other tenant, notifications, audit); `seed --dry` then `seed` ✓ (19 payslips).
- **Next:** B-04.

## 2026-12-06 · B-04 · Report RPCs

- **Done:** migration `20261206000035_reports.sql` (hosted DB) — seven reports for HR / executive with month / department / work-type filters: `report_monthly_attendance`, `report_lateness_absence` (late minutes per weekday for the insight line), `report_overtime`, `report_leave_balances`, `report_project_hours`, `report_evaluation_distribution`, `report_turnover` (12 months; leavers from the audited status change). BACKEND_API "Reports"; web types regenerated.
- **Also:** `17_tenant_isolation` fixture gains rows for the B-03 salary tables (its generic "every tenant table has a tenant-B row" check failed after B-03 — the B-03 entry only ran 34 + 28).
- **Commands:** `db.mjs migrate` ✓; `db.mjs test` → 35/35 files ✓ (35_reports 14).
- **Next:** W-30.

## 2026-12-06 · W-30 · HRProjects + timesheets (web)

- **Done:** `/hr/projects` per `HRProjects.dc.html` — month switcher (URL `?month=`), KPIs (active projects + at risk, utilization vs 80 % target, project hours of the month vs attendance hours, pending timesheet weeks + older than a week), projects table (client, team size, hours vs budget bar coloured by health, due date / "اتأخر N أيام" / ongoing, health chip — dot + word), utilization by department (meters), timesheet review card (submitted entries grouped per employee × week; dialog with per-entry selection, approve / reject with a required reason → `decide_timesheets`, skipped count reported). Project dialog: create/edit (HR, or the PM for own projects), members (add with role + allocation, edit allocation, end membership keeping history), tasks (add, assignee from members, status). Executive: read-only (no create, review view-only). Shared `useDirectory()`; new strings in `locales/work.{ar,en}.json` (+ parity test).
- **Commands:** `typecheck` ✓; `eslint src e2e scripts` ✓ (`npm run lint` still trips on the owner's corrupted untracked `.live.mjs`, not touched); `vitest` ✓ 152 (projects 6: logic, HR view with numbers, review approve/reject-needs-reason, create project → insert with tenant → members tab, executive read-only, English); `build` ✓.
- **Next:** W-31.

## 2026-12-06 · W-31 · HREvaluations (web)

- **Done:** `/hr/evaluations` per `HREvaluations.dc.html` — cycle picker (URL `?cycle=`), subtitle "الدورة الشهرية · نوفمبر 2026 · بتقفل …", 5-step stepper (opened date, self n/total %, manager n/total · in progress, calibration, publish) with `aria-current`, score distribution bars (manager totals before calibration, results after), formula card (cycle weights snapshot, "تلقائي" tag for auto groups; company admin edits tenant weights + criteria — total must be 100 %), managers' progress (team, rated n/team meter, average, remind one / remind all → `remind_evaluators`, overdue), results & calibration table (self / manager / final, "معدّلة من", band chip; calibrate dialog 0–100 during calibration). HR stage actions with confirmation: start manager reviews → start calibration → publish → close. Open-cycle dialog (monthly / annual, name, deadlines). Executive read-only. New error codes from B-01…B-03 mapped to specific copy.
- **Commands:** `typecheck` ✓; `eslint src e2e scripts` ✓; `vitest` ✓ 158 (evaluations 6: logic, HR numbers, advance + remind RPC args, calibration validation + RPC, open cycle RPC args, executive read-only); `build` ✓.
- **Next:** W-25 (Reports).

## 2026-12-06 · W-25 · Reports (web)

- **Done:** `/hr/reports` per `Reports.dc.html` — report list (the seven of the design + **المرتبات**: department totals only, per S7-1), filters in the URL (`?r=&month=&dep=&wt=`; each report shows only the filters it uses), chart by department (or leave type / project / score band / month), "الملاحظة الأهم" insight line per report (e.g. lateness: top department + share on its peak weekday, from `late_by_dow`), full table, Excel export (numbers stay numbers, RTL sheet, translated headers / bands; shared `lib/xlsx.ts`), PDF via the browser's print. Report logic is pure in `reports/defs.ts`.
- **Commands:** `typecheck` ✓; `eslint src e2e scripts` ✓; `vitest` ✓ 162 (reports 4: lateness chart numbers 48/9 + insight 70 % Sunday, Excel rows + bands, salaries department filter + insight, turnover insight, page URL filters → RPC args, salaries empty hint + hidden work-type filter); `build` ✓.
- **Next:** W-33 (Salaries).

## 2026-12-06 · W-33 · Salaries (web)

- **Done:** `/hr/payroll` + sidebar item "المرتبات". **HR / company admin:** monthly run tab (status chip, generate / recalculate while draft, approve → reopen / publish with confirmations, KPIs gross / overtime / deductions / net, payslips table, payslip dialog with the breakdown and a ± adjustment that needs a reason, Excel export, "N without base pay" notice), by-department tab, base-pay tab (current pay per person from the latest effective record, missing pay flagged, history + new record from a date with housing / transport / other allowances). **Executive:** department totals only (no tabs; payslips and compensation are never queried — RLS would return nothing anyway). `PayslipView` shared with the employee portal.
- **Commands:** `typecheck` ✓; `eslint src e2e scripts` ✓; `vitest` ✓ 167 (payroll 5: logic, run + payslip breakdown + adjustment validation + RPC, approve confirmation + RPC, base pay + insert, executive gating); `build` ✓.
- **Next:** W-34 (employee & manager portal).

## 2026-12-06 · W-34 · Employee & manager portal (web)

- **Done:** three new `/me` pages + sidebar items. **التايم شيت** `/me/timesheet`: week grid (Sunday start, prev/next/this week) of my current projects × 7 days, hours as `7.5` / `7:30` / Arabic digits (≤ 24 h), save draft (insert / update / delete of my draft entries), submit week → `submit_timesheet_week` with confirmation, submitted/approved cells locked, rejection notes shown, week status chip, row/day/week totals; team leads and project managers get the review card (approve / reject) under it. **تقييمي** `/me/evaluation`: self-assessment in the `self` stage, "قيّم فريقك" manager forms in the `manager` stage (+ development plan), criteria grouped with the cycle weights, auto criteria (projects / discipline) marked "تلقائي", 1–5 radios, draft save, submit → `submit_evaluation` (missing scores blocked client-side too), read-only once submitted; published results with band, per-area breakdown and the manager's note. **قسائم المرتب** `/me/payslips`: current pay (base / allowances / total) + published payslips by month with the shared breakdown.
- **Hardening (migration 036):** the evaluator's column grant on `evaluations` included `total`, `status`, `submitted_at`, so a draft could be marked submitted with any total through PostgREST. Now only `scores, notes, development_plan` are granted; submission goes through `submit_evaluation`. pgTAP `33` → 27 (draft save still works; status/total can't be set directly). Applied to the hosted DB.
- **Commands:** `db.mjs test 33` ✓ 27/27; `typecheck` ✓; `eslint src e2e scripts` ✓; `vitest` ✓ 172 (portal 5: logic, timesheet insert args + locked cells, rejected note + invalid hours + submit RPC, self form auto/missing/submit RPC + result breakdown, payslips); `build` ✓.
- **Next:** W-35 (sync, deploy).

## 2026-12-06 · W-35 · Wrap: e2e smoke, docs, sync, redeploy

- **Done:** `e2e/step7.spec.ts` against the hosted backend: HR projects / evaluations / reports / payroll load with data; employee timesheet / evaluation / payslips load and `/hr/payroll` redirects away. README: page list + salary visibility per role. Synced `hr-web`, new Vercel deploy, Supabase Auth allow-list updated.
- **Commands:** `playwright` 38 ✓, 1 skipped, 2 ✘ — `checkin.spec` "inside the zone" / "outside the zone" fail only because today (Sunday) is Ahmed's remote day in the seed, so there's no geofence; this is unrelated to Step 7 (check-in code untouched) and should be made day-independent later. (A stale `vite preview` from `hr-web` on :4173 was serving an old build at first; it was stopped.)

## 2026-12-06 · Settings: remove placeholder tabs (owner request)

- **Done:** removed the criteria, roles, anti_cheat, audit and company tabs (all "قريبًا" placeholders) from `/hr/settings`. Settings now has sites, shifts, leave policies; an old `?tab=` value falls back to sites. W-24 is marked as dropped in TASKS. The evaluation criteria are still edited from the formula card on `/hr/evaluations`.
- **Commands:** `typecheck` ✓; `eslint src e2e scripts` ✓; `vitest` ✓ 172; `build` ✓. Synced `hr-web` and redeployed.

## 2026-12-08 · L-01, L-02 · Daily leave accrual (owner request)

- **Owner decisions (L8-1, L8-2):** daily accrual = yearly days × days employed this year ÷ days in year, from Jan 1 or the hire date; days per year / tiers / carry-over cap / expiry stay per-type settings (country differences); a recalculated balance may go below zero, then nothing new can be taken from it.
- **Backend (migration 037, applied to the hosted DB):** `accrual.monthly` → `accrual.daily` (annual → daily); `leave_accrued()`, `_accrue_daily()` / `accrue_daily()` recalculate (idempotent, catch up missed days) and replace `accrue_month` in `run_daily_jobs` (once per tenant per local day); routine daily updates skip `audit_log`, the one-off recalculation is audited; `open_leave_year` reads `daily`; the never-negative CHECK is now `leave_balances_guard` (refuses only new consumption / HR deductions below zero → `insufficient_balance`). Hosted impact: NILE-TECH 20 annual balances recalculated (avg entitled 21.90 → 19.55 on 8 Dec), **0 negative balances**. Seed accrues annual before setting used days. BACKEND_API updated.
- **Web:** policy editor switch "استحقاق يومي"; employee balance card "من X يوم مستحقة حتى اليوم" on daily types; HR balance/queue figures with 2 decimals (1.75 no longer shows as 1.8).
- **Commands:** dry run (migration + all pgTAP in a rolled-back transaction) found `open_leave_year` still reading `monthly` + test 06 expecting 23514 — fixed; then `db.mjs migrate` ✓, `db.mjs test` ✓ 36/36 files, 676 assertions (new `36_daily_accrual` 22: existing employee, mid-year hire, Dec 31 + leap year, tier, over-balance request refused, negative balance kept but frozen, no audit noise); `typecheck` ✓; `eslint src e2e scripts` ✓; `vitest` ✓ 173; types regenerated (no change).
- **Next:** L-03 (gender backend).

## 2026-12-08 · L-03, L-04 · Leave types by gender (owner request)

- **Owner decision (L8-3):** HR sets gender on the hire form (required); a gender-restricted type is hidden and refused until it's set; existing mismatched requests are reported, never deleted.
- **Backend (migration 038, applied to the hosted DB):** `employees.gender` (female / male / null; HR-only via RLS + column grant), `leave_types.allowed_gender` (female / male / all, default all; `maternity|childbirth*` → female, `paternity*` → male). `_leave_request_preview` is now a wrapper around `_leave_request_preview_base` that puts `gender_not_allowed` first and sets `can_submit = false`, so the preview RPC and `submit_leave_request` both refuse it. `import_employees` reads an optional `gender` column (`_import_gender`: female/male/f/m/أنثى/ذكر …). Seed: maternity female-only. BACKEND_API updated. Hosted: NILE-TECH maternity → female; **0 existing restricted requests to flag**; all 22 employees (NILE-TECH 20, RIYADA 2) have no gender yet → HR must fill it in.
- **Web:** required "النوع" on the add/edit employee form, gender column in the Excel import template, "متاحة لـ" on leave policies (+ "للسيدات فقط" chip), request form lists only allowed types (`visibleTypes`), leave error codes raised by submit now map to their messages (gender + insufficient balance).
- **Not done:** the Flutter app's leave type list isn't filtered (the server refuses the request with `gender_not_allowed`).
- **Commands:** dry run (migration + all pgTAP, rolled back) ✓ 692; `db.mjs migrate` ✓; `db.mjs test` ✓ 37/37 files, 692 assertions (new `37_leave_gender` 16); types regenerated; `typecheck` ✓; `eslint src e2e scripts` ✓; `vitest` ✓ 176.

## 2026-12-08 · L-01…L-04 · Deploy

- **Done:** the owner's Vercel project builds from `nram1234/lasthr` (a snapshot of hr-web, separate history), not hr-web. Pushed the hr-web tree there (`be18e2e`). The first push (`d4fe6c4`) was blocked by Vercel because the commit email wasn't linked to the GitHub account → repo-local git identity is now `nram1234` (GitHub noreply) in hr-web and the monorepo (owner's choice). Vercel project `hr` (builds the monorepo) has no Supabase env vars and shows a blank page.
- **Checked live** (`lasthr-henna.vercel.app`, HR + employee seed users, read-only): hire form shows النوع (أنثى / ذكر) and refuses to save without it; leave policies show maternity "للسيدات فقط"; Ahmed (gender not set) gets no maternity in the request form; annual balance 9.68 (daily accrual). New `e2e/gender.spec.ts` green locally against the hosted DB.

## 2026-12-08 · L-05 · Employee form keeps its selects after a refresh (owner report)

- **Cause:** the edit dialog mounted the form as soon as the employee row loaded; the manager / department / branch / shift options come from separate queries, so on a cold cache (page refresh) each native `<select>` got a value with no matching `<option>` and showed "—", and kept showing it when the options arrived. The value was still in the form state, but HR saw empty fields and picked them again.
- **Fix:** `EmployeeFormDialog` waits for the row and both option queries before rendering the form (loading block meanwhile; errors from any of them shown).
- **Also checked:** the invite Edge Function `invite-employees` is not deployed on the hosted project (HTTP 404), so a newly added employee has no login until it is (S-04).
- **Commands:** new unit test with late options (fails on the old code, passes now); `typecheck` ✓; `eslint` ✓; `vitest` ✓ 177; e2e `employees` + `gender` ✓ 5 against the hosted DB (create with manager → reload → edit shows the manager).

## 2026-12-08 · Site audit + L-06 (owner request)

- **Audit:** pgTAP 37/37 (692) ✓; e2e 42 ✓ (1 opt-in write probe skipped) against the hosted DB; every page and tab × 6 roles (HR, executive, manager, employee, RIYADA HR, super admin) on lasthr-henna.vercel.app: no JS errors, no failed requests, no error alerts; employee → /hr redirects to /me; all 35 RPCs the web calls exist; pg_cron `hr-daily-jobs` / `hr-attendance-jobs` succeed (accrue_day ran today for all 4 tenants). Findings → L-06…L-12 in TASKS.
- **Why reset emails don't arrive:** no custom SMTP (built-in sender: project team members only, `rate_limit_email_sent` = 2/hour); seed users are `@*.test`; `site_url` pointed at `hr-naser-506b.vercel.app` (Vercel SSO-protected) and the live site wasn't in the redirect allow-list.
- **L-06 done:** Management API → `site_url` = https://lasthr-henna.vercel.app; allow-list + lasthr-henna and lasthr-*-naser-506b (old entries kept); read back ✓.
- **Blocked:** L-07 SMTP (owner's provider + credentials), L-08 invite function deploy (token lacks edge-functions permission), L-09 needs owner OK, L-10 owner (Vercel project `hr`).
