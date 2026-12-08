# TASKS — HR SaaS (backend + mobile + dashboard)

Source of truth for the build. Rules: `PROMPT.md` → "Working rules while executing".
Markers: `[ ]` todo · `[~]` in progress · `[x]` done · `[!]` blocked (reason on the line).
Prefixes: `S` setup/housekeeping · `A` backend (`hrapp/supabase/`) · `M` mobile (`hrapp/`) · `D` dashboard (`Dashboard/`) · `I` integration · `P2`/`P3` later phases.
Line format: `ID · title · depends: … · done when: … · files: …`
Backend file names: `migrations/00NN_x.sql` below is shorthand — real files are `migrations/2026120300NNNN_x.sql` (CLI timestamp format). Run with `hrapp/supabase/scripts/db.mjs` (`migrate`, `test`); "`db reset` clean" = `migrate` succeeds and `test` stays green.

## Summary

| Step | Scope | Total | Done | In progress | Blocked | Remaining |
|---|---|---|---|---|---|---|
| 0 | Planning, git | 4 | 3 | 0 | 1 | 0 |
| 1 | Backend (A) | 35 | 30 | 0 | 0 | 5 |
| 2 | Mobile MVP (M) | 35 | 18 | 0 | 0 | 17 |
| 3 | Dashboard MVP (D) | 28 | 27 | 0 | 1 | 0 |
| 4 | Integration (I) | 12 | 0 | 0 | 0 | 12 |
| 5a | Phase 2 (P2) | 22 | 0 | 0 | 0 | 22 |
| 5b | Phase 3 (P3) | 12 | 0 | 0 | 0 | 12 |
| 6 | React web (A-36…39 + W) | 42 | 33 | 0 | 0 | 9 |
| **All** | | **190** | **111** | **0** | **2** | **77** |

**Execution order (owner priority, 2026-12-03: "finish everything for the web dashboard first"):**
1. Backend tasks the dashboard needs: A-12 → A-18, A-20 → A-23, A-26, A-27, A-30, A-31, A-32 (+ A-24, A-29 when cheap). Deferred until the mobile step: A-19 (`attendance-check`), A-25 (notify/FCM), A-28 (check-in reminders cron).
2. Step 3 (D-01 … D-27) **before** Step 2. Shared Freezed models and ARB keys are defined first in `Dashboard/` (and listed in both `docs/SHARED_MODELS.md`); the mobile app mirrors them later (M-03 / M-08 then depend on D-04 / D-05 instead of the reverse). D-01/D-03 no longer wait for M-01/M-04: D-03 adds `tool/check_theme_sync.sh` to **both** projects.
3. Then Step 2 (mobile), Step 4, Step 5.
4. **Step 6 (owner decision 4 Dec 2026, D18–D21):** React web app in `web/` — backend A-36…A-39 first, then W-01…; employee portal before the HR pages. D-28 (Flutter dashboard restyle) deferred.

Known risks / likely blockers (checked 2026-12-03):
- No Docker / Supabase CLI / Deno (brew blocked until Xcode CLT installed). Owner decision 2026-12-03: develop against the **hosted** project via the IPv4 session pooler with a Node `pg` runner. Consequences: no `supabase start` / `supabase test db` → own runner for migrations + pgTAP; the custom access token hook, Edge Function deploys and Realtime/Storage config need either a `SUPABASE_ACCESS_TOKEN` (Management API) or manual dashboard steps; Deno tests for Edge Functions can't run locally until Deno is available.
- FCM (Q12) needs a Firebase project + `google-services.json` / `GoogleService-Info.plist` + service account → M-28 / A-25 may be `[!]` until provided.
- Root/jailbreak signal (hrapp B3 "Verify") needs a package not in the locked list (e.g. `flutter_jailbreak_detection`) → ask before adding (M-14).

---

## Step 0 — Planning & repo

- [x] S-01 · Task breakdown, PROGRESS.md, git init · depends: — · done when: `TASKS.md`, `PROGRESS.md`, root `.gitignore` committed as first commit; owner approved the plan · files: `TASKS.md`, `PROGRESS.md`, `.gitignore`
- [x] S-03 · Enable custom access token hook on the hosted project (`public.custom_access_token_hook`) via Management API (owner sent access token) · depends: A-10 · done when: a real sign-in returns a JWT with tenant_id, employee_id, roles · files: — (project config)
- [!] S-04 · Deploy Edge Functions (`invite-employees`, later `attendance-check`, `notify`) to the hosted project · blocked: the access token lacks `edge_functions_write` — owner creates a token with that permission (or deploys from the dashboard) · depends: A-26 · done when: `POST /functions/v1/invite-employees` answers 401 without a JWT and invites with an HR JWT · files: `hrapp/supabase/functions/`
- [x] S-02 · Remove obsolete `prompts/` folder (owner OK 2026-12-03) · depends: S-01 · done when: folder deleted & committed, or kept by owner decision noted here · files: `prompts/`

## Step 1 — Backend (`hrapp/supabase/`, spec: `hrapp/PROMPT.md` Part A)

Setup
- [x] A-00 · Toolchain → hosted project `tnznthjsteyqbwwpioiw` via IPv4 session pooler (aws-0-eu-central-1) + Node `pg` client (owner chose this over Docker/CLI) · depends: S-01 · done when: connection OK, required extensions available · files: `hrapp/supabase/.env` (ignored)
- [x] A-01 · Supabase folder (hand-written `config.toml`, CLI-compatible layout), Node migration/test runner (`scripts/db.mjs`: apply pending migrations tracked in `supabase_migrations.schema_migrations`, run pgTAP files), extensions migration (postgis, pg_cron, pgcrypto, pg_net, pgtap), `.env.example`, README skeleton · depends: A-00 · done when: runner applies migration 0001 on the hosted DB; extensions listed in `pg_extension`; re-run is a no-op · files: `hrapp/supabase/scripts/`, `hrapp/supabase/config.toml`, `migrations/0001_extensions.sql`, `hrapp/supabase/.env.example`, `hrapp/supabase/README.md`

Schema
- [x] A-02 · Enums (work_type, app_role, day_status, check_method, event_result, request_status, cycle_type, cycle_stage) · depends: A-01 · done when: migration applies; enums visible · files: `migrations/0002_enums.sql`
- [x] A-03 · Core tenancy tables: plans, tenants (settings jsonb defaults), platform_admins, branches, departments, employees, user_roles + tenant_id indexes, RLS enabled (deny-all) · depends: A-02 · done when: `db reset` clean; every table has `relrowsecurity = true` · files: `migrations/0003_core.sql`
- [x] A-04 · Shifts, employee_shifts, sites (geography Point, radius check 50–300), devices (one active per employee — partial unique index), location_consents · depends: A-03 · done when: `db reset` clean; constraint violations raise · files: `migrations/0004_shifts_sites_devices.sql`
- [x] A-05 · Attendance tables: attendance_events (idempotency_key unique), attendance_days (unique employee+date), regularization_requests, site_visits, presence_status · depends: A-04 · done when: `db reset` clean · files: `migrations/0005_attendance.sql`
- [x] A-06 · Leave tables: leave_types, leave_balances (`available` generated, check ≥ 0), leave_requests, holidays · depends: A-03 · done when: `db reset` clean · files: `migrations/0006_leaves.sql`
- [x] A-07 · Work tables: projects, project_members, tasks, timesheet_entries, daily_reports · depends: A-03 · done when: `db reset` clean · files: `migrations/0007_work.sql`
- [x] A-08 · Evaluation tables: evaluation_criteria, evaluation_cycles, evaluations, evaluation_results · depends: A-03 · done when: `db reset` clean · files: `migrations/0008_evaluations.sql`
- [x] A-09 · Platform & comms: subscriptions, invoices, usage_snapshots, notifications, push_tokens, audit_log, support_access_grants · depends: A-03 · done when: `db reset` clean · files: `migrations/0009_platform.sql`

Security
- [x] A-10 · Auth helpers (`auth_tenant_id`, `auth_employee_id`, `has_role`, `is_manager_of`, `is_super_admin`) + custom access token hook (tenant_id, employee_id, roles) registered in config.toml · depends: A-03 · done when: a test user's JWT contains the 3 claims; helpers return them · files: `migrations/0010_auth_helpers.sql`, `config.toml`
- [x] A-11 · pgTAP harness: test helpers to create users per role/tenant and impersonate (`set local role` + `request.jwt.claims`) · depends: A-10 · done when: `supabase test db` runs a smoke test green · files: `supabase/tests/00_helpers.sql`, `tests/01_smoke.test.sql`
- [x] A-12 · RLS core tables (tenants, branches, departments, employees, user_roles, shifts, employee_shifts, sites, devices, location_consents) · depends: A-04, A-11 · done when: policies exist for every op; quick pgTAP checks pass · files: `migrations/0011_rls_core.sql`
- [x] A-13 · RLS attendance + location privacy (raw lat/lng only for self, direct manager, HR — via column privileges / secured view) · depends: A-05, A-12 · done when: pgTAP: employee can't read colleague coords; manager direct reports only; HR whole tenant · files: `migrations/0012_rls_attendance.sql`, `tests/03_location_privacy.test.sql`
- [x] A-14 · RLS leaves, work, evaluations · depends: A-06, A-07, A-08, A-12 · done when: policies for every op; pgTAP role checks pass · files: `migrations/0013_rls_leaves_work_eval.sql`
- [x] A-15 · RLS platform/comms; Super Admin (tenants/subscriptions/usage only); `support_access_grants` (time-boxed, scoped, every read audited) · depends: A-09, A-12 · done when: pgTAP: Super Admin can't read employees without grant, can with active grant, read is logged · files: `migrations/0014_rls_platform.sql`, `tests/04_super_admin.test.sql`
- [x] A-16 · audit_log trigger on sensitive tables (employees, devices, attendance corrections, leave decisions, evaluations, settings, roles, support grants) · depends: A-15 · done when: pgTAP: update on each table writes before/after jsonb + actor · files: `migrations/0015_audit.sql`, `tests/05_audit.test.sql`
- [x] A-17 · pgTAP tenant isolation sweep: tenant-A user can't select/insert/update/delete any tenant-B row in **every** table (generated over `information_schema`) · depends: A-13, A-14, A-15 · done when: `supabase test db` green; test fails if a new table lacks RLS · files: `tests/02_tenant_isolation.test.sql`

Attendance logic
- [x] A-18 · SQL attendance core: resolve allowed site(s) by work type / hybrid day / field assignment; geofence (`ST_DWithin`, `ST_Distance`); day computation (present/late via shift+grace, worked, early leave, overtime, breaks, night shift crossing midnight) as `record_attendance_event` (security definer, idempotent) · depends: A-13 · done when: pgTAP: accept at 42 m, reject at 380 m, pending_exception by policy; late/early/overtime incl. midnight; same idempotency key → one row · files: `migrations/0016_attendance_logic.sql`, `tests/06_geofence.test.sql`, `tests/07_day_math.test.sql`, `tests/08_idempotency.test.sql`
- [ ] A-19 · Edge Function `attendance-check` + `_shared/` (client, auth, errors, cors): JWT → employee, device binding (pending device on mismatch), mock/accuracy rejects, offline window → `uploaded_late`, receipt JSON (CheckInSuccess) · depends: A-18 · done when: Deno tests pass; `supabase functions serve` + curl returns receipt / `device_not_bound` / `gps_too_weak` · files: `supabase/functions/attendance-check/`, `supabase/functions/_shared/`
- [x] A-20 · RPCs `submit_regularization`, `decide_regularization`, `decide_attendance_exception`, `approve_device_change` (+ reset device) · depends: A-18 · done when: pgTAP: only manager/HR can decide; day recomputed; audited · files: `migrations/0017_attendance_decisions.sql`, `tests/09_decisions.test.sql`

Leaves
- [x] A-21 · Working-days function (weekend from tenant + holidays, half day) + `leave_request_preview` (balance after, team overlap, department `min_presence`, approval path) · depends: A-14 · done when: pgTAP: weekend/holiday exclusion, conflicts detected · files: `migrations/0018_leave_preview.sql`, `tests/10_leave_days.test.sql`
- [x] A-22 · `submit_leave_request`, `decide_leave_request` (manager → HR if type requires), `cancel_leave_request` (pending only); atomic `pending`/`used` balance updates; attendance_days marked `leave` · depends: A-21 · done when: pgTAP: balance never negative, path correct, cancel restores pending · files: `migrations/0019_leave_flow.sql`, `tests/11_leave_flow.test.sql`

Aggregates, comms, import
- [x] A-23 · `team_today(manager)`, `tenant_today(branch?, department?)`, `tenant_trend(days)` (on-time vs late), pending-approval counters · depends: A-18, A-22 · done when: pgTAP on seeded fixtures returns expected counts; RLS respected · files: `migrations/0020_aggregates.sql`, `tests/12_aggregates.test.sql`
- [ ] A-24 · `compute_auto_scores(cycle)` (discipline from attendance; project score from on-time delivery + hours vs budget) · depends: A-08, A-18 · done when: pgTAP on fixture data returns expected scores · files: `migrations/0021_auto_scores.sql`, `tests/13_auto_scores.test.sql`
- [ ] A-25 · `notify` Edge Function (writes `notifications`, FCM HTTP v1 via `FCM_SERVICE_ACCOUNT`), `register_push_token` RPC, DB triggers → notify on leave decision / exception / regularization · depends: A-19, A-22 · done when: Deno test with mocked FCM passes; notification rows created by triggers (FCM send verified when secret exists) · files: `supabase/functions/notify/`, `migrations/0022_notifications.sql`
- [x] A-26 · Public `tenant_by_code(code)` RPC (login) + `employees-import` Edge Function (validate rows, dry-run errors, commit, invite emails via Auth admin, user_roles) · depends: A-19 · done when: Deno tests: dry-run returns row errors; commit creates employees + invites; duplicate rows rejected · files: `supabase/functions/employees-import/`, `migrations/0023_tenant_lookup.sql`
- [x] A-27 · Platform RPCs: `sa_create_tenant` (+ admin invite), `sa_list_tenants` (usage, seats), support grant create/revoke · depends: A-15, A-26 · done when: pgTAP: only platform admin can call; no employee data returned · files: `migrations/0024_platform_rpcs.sql`, `tests/14_platform_rpcs.test.sql`

Cron, realtime, storage
- [x] A-28 · pg_cron attendance jobs: auto-close missing check-outs (+ in-app notify), mark absences after shift end + grace · depends: A-23 · done when: pgTAP with fixed clock → expected rows · files: `migrations/…_cron_attendance.sql`, `tests/26_cron_attendance.test.sql`
- [ ] A-28b · Check-in/out reminder notifications from shift times (push via notify/FCM) · depends: A-25, A-28 · done when: reminder rows/pushes created at shift start − 15 min and end · files: `migrations/`
- [x] A-29 · pg_cron: monthly accrual + yearly carry-over/expiry, nightly location retention purge (per tenant days), daily usage snapshot · depends: A-22, A-28 · done when: pgTAP on job functions; coords nulled after retention, distance/site/result kept · files: `migrations/0026_cron_leaves_retention.sql`, `tests/16_cron_leaves.test.sql`
- [x] A-30 · Realtime publication (attendance_events, attendance_days) + private Storage buckets (attachments, visit-photos, signatures, avatars, tenant-assets) with `tenant_id/employee_id` path policies · depends: A-13 · done when: pgTAP storage policy tests pass; publication lists both tables · files: `migrations/0027_realtime_storage.sql`, `tests/17_storage.test.sql`

Seed & docs
- [x] A-31 · `seed.sql`: نايل تك (NILE-TECH, Africa/Cairo, Fri+Sat), 3 branches + client sites, departments, shifts (صباحي/مسائي), people from the designs (`renderVals()`), leave types/balances/requests, holidays, projects, evaluations, one Super Admin, second tenant · depends: A-17, A-29, A-30 · done when: `supabase db reset` seeds; demo logins documented · files: `hrapp/supabase/seed.sql`
- [x] A-32 · `hrapp/docs/BACKEND_API.md` (every table/RPC/Edge Function with request/response JSON) + full `supabase/README.md` (run locally, env, functions, RLS overview) · depends: A-31 · done when: every RPC/function in migrations is documented (grep check) · files: `hrapp/docs/BACKEND_API.md`, `hrapp/supabase/README.md`
- [ ] A-33 · Step 1 wrap: fresh `db reset` + `supabase test db` green, Deno tests green; DECISIONS/OPEN_QUESTIONS updated in both projects; summary table updated; report to owner · depends: A-32 · done when: all green and owner review requested · files: `TASKS.md`, `*/docs/DECISIONS.md`, `*/docs/OPEN_QUESTIONS.md`

## Step 2 — Mobile MVP (`hrapp/`, spec: `hrapp/PROMPT.md` Part B, phase 1)

> **Design v2.1 "navy + coral" (approved 4 Dec 2026)** — `hrapp/design/screens/*.dc.html` are the reference for every screen task below. Rules: primary action buttons = coral fill `c.cta` with navy label `c.onCta` (FilledButton already does this by theme — never hand-build a primary button on `c.primary`); hero/summary cards and links = navy `c.primary`; warm background `c.background`, white cards `c.surface`; TabBar = white surface + top border, active item navy + small coral dot; coral is never used as text on white; titles/numbers Readex Pro (`HrType.displayTime/titleXl/displayStat/titleLarge/titleMedium`), body IBM Plex Sans Arabic; Western digits. Ignore the Figma file for colours (old teal).

Foundation
- [x] M-01 · Packages (pinned stable): riverpod 3 + generator, freezed, json_serializable, go_router, supabase_flutter, geolocator, device_info_plus, secure storage, connectivity_plus, permission_handler, drift, flutter_map, latlong2, intl, flutter_localizations; stricter `analysis_options.yaml` · depends: S-01 · done when: `flutter pub get` + `flutter analyze` clean · files: `hrapp/pubspec.yaml`, `hrapp/analysis_options.yaml`
- [x] M-02 · Env + bootstrap: `env/dev.example.json`, `env/prod.example.json`, `Env` class, `main.dart` (Supabase.initialize, ProviderScope, error zone, logging) · depends: M-01 · done when: app boots with `--dart-define-from-file=env/dev.json`; missing env → clear error · files: `hrapp/env/`, `lib/main.dart`, `lib/core/env/`
- [x] M-03 · l10n: `l10n.yaml`, `app_ar.arb` (default) + `app_en.arb`, locale provider (persisted), Arabic-Indic digits helper · depends: M-01 · done when: `flutter gen-l10n` OK; test switching locale flips direction · files: `lib/l10n/`, `lib/core/l10n/`
- [x] M-04 · Theme wiring (theme mode provider system/light/dark) + `tool/check_theme_sync.sh` in hrapp · depends: M-03 · done when: app uses `HrTheme.light()/dark()`; script exits 0 on identical theme, 1 on diff · files: `lib/app/`, `hrapp/tool/check_theme_sync.sh`
- [x] M-05 · Core: Failure/Result, connectivity provider, device hash (device_info + secure storage), secure session storage · depends: M-02 · done when: unit tests for Result + device hash stability · files: `lib/core/{failures,connectivity,device}/`
- [x] M-06 · Core widgets 1: HrStatusChip (dot + word, golden), HrCard, HrListRow, HrTopBar, HrPrimaryButton, HrSegmented · depends: M-04 · done when: golden for status chip (ar/en, light/dark) passes · files: `lib/core/widgets/`, `test/core/widgets/`
- [x] M-07 · Core widgets 2 (States board): HrSkeleton, HrEmpty, HrError (retry), offline banner, error toast · depends: M-06 · done when: widget tests match `States.dc.html` copy · files: `lib/core/widgets/`
- [x] M-08 · Shared Freezed models + DTOs from BACKEND_API (Tenant, Employee, Roles/Claims, Shift, Site, Device, AttendanceEvent, AttendanceDay, CheckReceipt, Regularization, LeaveType/Balance/Request/Preview, Holiday, AppNotification, TeamTodayRow) + `docs/SHARED_MODELS.md` · depends: A-32, M-01 · done when: JSON round-trip tests vs BACKEND_API samples pass · files: `lib/features/*/domain`, `lib/features/*/data/dto`, `hrapp/docs/SHARED_MODELS.md`
- [x] M-09 · Router (go_router) + guards (auth, consent, role) + shell with employee/manager TabBar (`TabBar.dc.html`), routes from design README · depends: M-04, M-06 · done when: widget test: unauth → /login, manager sees manager tabs · files: `lib/app/router.dart`, `lib/app/shell/`

Auth & onboarding
- [x] M-10 · Auth data/domain: company code → `tenant_by_code`, sign in by email or phone, session persistence, JWT claims, device binding on first login · depends: M-05, M-08, A-26 · done when: unit tests (mocked repo) for success / wrong code / device needs approval · files: `lib/features/auth/`
- [x] M-11 · Login screen (`Login.dc.html`): language switch, show/hide password, device-binding note, "needs HR approval" state, forgot password · depends: M-09, M-10 · done when: widget tests ar/en pass; matches design · files: `lib/features/auth/presentation/`
- [x] M-12 · LocationConsent screen + `location_consents` repo + consent-version guard; OS permission only after accept; "مش دلوقتي" path · depends: M-11 · done when: widget test: OS prompt not requested before accept · files: `lib/features/onboarding/`
- [x] M-13 · Platform setup: iOS Info.plist + InfoPlist.strings (ar/en), CFBundleLocalizations, no background location; Android perms, no background location, minSdk ≥ 23; app label (Q9 placeholder); placeholder icon/splash · depends: M-01 · done when: `flutter build apk --debug` and `flutter build ios --no-codesign` succeed · files: `hrapp/ios/Runner/`, `hrapp/android/app/`

Attendance
- [x] M-14 · Location service: on-demand geolocator read (no stream), accuracy, `isMocked`; root/jailbreak signal (package needs owner OK) · depends: M-12 · done when: unit tests with fake geolocator · files: `lib/core/location/`
- [x] M-15 · Attendance repository: `attendance-check` call, error → Arabic message mapping, today's day + sites + shift fetch · depends: M-08, M-14 (A-19 deferred: calls the `attendance_check` RPC directly — allowed by BACKEND_API — until the Edge Function can be tested/deployed, S-04) · done when: unit tests for every error code mapping · files: `lib/features/attendance/{data,domain}/`
- [x] M-16 · Home — inside-zone state (big button, time, shift line, minutes to start) · depends: M-15, M-07 · done when: matches `Home.dc.html` state 1 · files: `lib/features/attendance/presentation/home/`
- [x] M-17 · Home — outside-zone state (disabled, distance, alert, exception request sheet with reason) · depends: M-16 · done when: exception request sends `exception_reason` · files: same
- [x] M-18 · Home — working state (ticking timer, progress to shift end, check-out, shortcuts) + widget tests for 3 states ar/en light/dark · depends: M-17 · done when: 12 widget test variants pass · files: same, `test/features/attendance/`
- [ ] M-19 · Verify screen: checklist (device, server time, inside circle w/ distance+accuracy, real location), refresh, static map (flutter_map) · depends: M-15 · done when: widget test; matches `Verify.dc.html` · files: `lib/features/attendance/presentation/verify/`
- [ ] M-20 · CheckInSuccess receipt from server response · depends: M-19 · done when: matches `CheckInSuccess.dc.html`; widget test · files: `lib/features/attendance/presentation/success/`
- [ ] M-21 · Offline queue (drift): save with idempotency key + `captured_offline_at`, auto-sync on reconnect, "حضورك اتسجّل على الموبايل" card · depends: M-15 · done when: unit tests: enqueue, retry, no duplicates, late-upload flag · files: `lib/core/offline/`, `lib/features/attendance/`
- [ ] M-22 · Attendance history: month switcher, summary tiles, calendar (Sat–Fri, tenant weekend, dot + semantics label), recent days · depends: M-15 · done when: matches `Attendance.dc.html`; widget test · files: `lib/features/attendance/presentation/history/`
- [ ] M-23 · Regularization sheet (time + reason) + repo · depends: M-22, A-20 · done when: submits and shows pending state · files: `lib/features/attendance/`

Leaves
- [ ] M-24 · Leaves data layer: balances, my requests, team calendar, holidays, preview, submit, cancel · depends: M-08, A-22 · done when: unit tests for preview mapping · files: `lib/features/leaves/{data,domain}/`
- [ ] M-25 · Leaves screen: annual hero + other balances, segmented (my requests / team calendar / holidays), status chips, cancel pending · depends: M-24, M-07 · done when: matches `Leaves.dc.html`; widget test · files: `lib/features/leaves/presentation/`
- [ ] M-26 · LeaveRequest: type chips w/ balance, date range, live preview (days, balance after, conflict, approval path), note + attachment (Storage), submit · depends: M-25 · done when: widget tests ar/en light/dark · files: `lib/features/leaves/presentation/request/`

Notifications & profile
- [ ] M-27 · Notifications: data layer, grouped list, unread dot, mark read, deep links · depends: M-09, M-08 · done when: matches `Notifications.dc.html`; deep-link test · files: `lib/features/notifications/`
- [ ] M-28 · Push: firebase_messaging + token registration (`register_push_token`) + local check-in/out reminders from shift · depends: M-27, A-25 · done when: token stored server-side on a device (needs Firebase project — may be `[!]`) · files: `lib/core/push/`, platform config
- [ ] M-29 · Profile: work type + schedule, shift, bound device, language (instant), theme, logout · depends: M-09, M-10 · done when: matches `Profile.dc.html`; switching language flips RTL/LTR live · files: `lib/features/profile/`
- [ ] M-30 · "My location data": my last 90 days of check-ins + who can see them · depends: M-29 · done when: shows only own rows (RLS) · files: `lib/features/profile/`

Manager
- [ ] M-31 · Approvals: filters, leave (with conflicts), out-of-zone exception (distance/accuracy/reason), regularization; approve/reject + reason · depends: M-09, A-20, A-22 · done when: matches `Approvals.dc.html`; widget test · files: `lib/features/manager/approvals/`
- [ ] M-32 · TeamToday: counts bar + list + remind button · depends: M-09, A-23 · done when: matches `TeamToday.dc.html` · files: `lib/features/manager/team_today/`

Design conformance
- [ ] M-35 · Design v2.1 navy + coral conformance pass on every mobile screen built in M-06…M-32: compare each against its `hrapp/design/screens/*.dc.html` board in light + dark; fix any primary button not on `c.cta`/`c.onCta`, TabBar style (white + border, navy active + coral dot), navy hero cards (Home zone card, Leaves annual balance, CheckInSuccess receipt header), status chips (dot + word, status colours from theme), fonts (Readex Pro titles/numbers, Plex body), radii (12 controls / 16 cards), Western digits; no hard-coded colours outside `lib/core/theme/` · depends: M-32 · done when: `flutter analyze` clean, tests green (update goldens), `tool/check_theme_sync.sh` passes, owner reviews screenshots of Login, Home (3 states), Leaves, Approvals in light/dark · files: `hrapp/lib/core/widgets/`, `hrapp/lib/app/shell/`, `hrapp/lib/features/*/presentation/`

Wrap
- [ ] M-33 · Dark/RTL/a11y pass: `DarkMode.dc.html`, text scale 1.3, tap targets ≥ 44, semantics; golden for TabBar · depends: M-11…M-32, M-35 · done when: goldens + a11y guideline tests pass · files: `test/`
- [ ] M-34 · Step 2 wrap: analyze + tests green, theme sync OK, SHARED_MODELS final, deviations + OPEN_QUESTIONS, summary updated, report · depends: M-33 · done when: owner review requested · files: `TASKS.md`, `hrapp/docs/`

## Step 3 — Dashboard MVP (`Dashboard/`, spec: `Dashboard/PROMPT.md` phase 1)

Foundation
- [x] D-01 · Packages (riverpod 3, freezed, go_router, supabase_flutter, fl_chart, flutter_map, data_table_2, excel, file_picker, url_launcher), analysis options, bundled Readex Pro + `allowRuntimeFetching = false` · depends: M-01 · done when: `flutter analyze` clean, no runtime font fetch · files: `Dashboard/pubspec.yaml`, `Dashboard/assets/fonts/`
- [x] D-02 · Env + bootstrap (`usePathUrlStrategy`, Supabase init) + `env/*.example.json` · depends: D-01 · done when: `flutter run -d chrome --dart-define-from-file=env/dev.json` boots · files: `Dashboard/lib/main.dart`, `Dashboard/env/`
- [x] D-03 · `tool/check_theme_sync.sh` in Dashboard + locale/theme providers · depends: D-02, M-04 · done when: script exits 0 against hrapp · files: `Dashboard/tool/`, `lib/app/`
- [x] D-04 · Define shared ARB keys first in Dashboard (ar template + en), `context.l10n`, digit/date formatting (owner priority: hrapp mirrors later in M-03) · depends: D-02 · done when: gen-l10n OK; RTL/LTR + Arabic-Indic digits tests pass · files: `Dashboard/lib/l10n/`
- [x] D-05 · Define shared Freezed models first in Dashboard (same names/JSON keys for hrapp) + `docs/SHARED_MODELS.md` in both · depends: A-32 · done when: models parse real API fixtures; round-trip tests pass · files: `Dashboard/lib/features/*/domain`, `Dashboard/docs/SHARED_MODELS.md`
- [x] D-06 · Core widgets: HrPageHeader, HrKpiTile, HrDataTable, HrFilterBar, HrStatusChip, HrMapCard, Empty/Error/Skeleton/permission-denied, HrConfirmDialog · depends: D-03 · done when: widget tests ar/en light/dark · files: `Dashboard/lib/core/widgets/`
- [x] D-07 · Router + guards (auth, role, tenant; "no access" page for employees; `/sa/*`) + AppShell + Sidebar (HR & SA modes; full ≥1200 / rail 800–1199 / drawer <800) · depends: D-06 · done when: matches `Sidebar.dc.html`; guard tests · files: `Dashboard/lib/app/`
- [x] D-08 · Auth: login (company code + email + password), forgot password, invite acceptance, session timeout/refresh, sign-out clears caches · depends: D-07, A-26 · done when: widget + provider tests · files: `Dashboard/lib/features/auth/`

Pages
- [x] D-09 · Overview data + 7 KPI tiles + "مستني موافقتك" counters + branch/department filters (query params) · depends: D-07, A-23 · done when: matches `Overview.dc.html` top half; provider tests · files: `features/overview/`
- [x] D-10 · Overview: branch map, alerts (mock attempts, repeated absence, device requests), 14-day chart, Excel export + widget test · depends: D-09 · done when: widget test ar/en light/dark · files: `features/overview/`
- [x] D-11 · Employees table: server pagination 25/50/100, debounced search, sort, type segmented, dept/branch filters, deep links · depends: D-07 · done when: matches `Employees.dc.html`; widget test · files: `features/employees/`
- [x] D-12 · Employee create/edit form (work type, hybrid schedule, shift, manager, sites) + invite by email · depends: D-11 · done when: creates employee via API; validation tests · files: `features/employees/`
- [x] D-13 · Import from Excel: template download → upload → validation preview (row errors) → commit via `employees-import` → invites · depends: D-12, A-26 · done when: unit tests for parsing/validation · files: `features/employees/import/`
- [x] D-14 · EmployeeProfile: header w/ live status, tabs overview / attendance (log: place · distance · method · status + privacy note) / leaves (balances) · depends: D-11 · done when: matches `EmployeeProfile.dc.html` · files: `features/employees/profile/`
- [x] D-15 · EmployeeProfile: projects / evaluations / audit tabs (lazy) + edit + reset device binding (confirm, audited) · depends: D-14, A-20 · done when: reset device works and appears in audit tab · files: same
- [x] D-16 · LiveAttendance: map with geofence circles + today's points by result (Realtime, scoped, disposed), legend, live feed · depends: D-07, A-30 · done when: new event appears without refresh (manual test logged) · files: `features/attendance/live/`
- [x] D-17 · LiveAttendance tabs: monthly log + regularizations + exceptions approve/reject · depends: D-16, A-20 · done when: decisions update rows; widget test · files: `features/attendance/`
- [x] D-18 · HRLeaves requests table: multi-select bulk approve/reject (manager-approved only when HR needed), conflict notes · depends: D-07, A-22 · done when: matches `HRLeaves.dc.html`; bulk approve unit tests · files: `features/leaves/`
- [x] D-19 · HRLeaves: month calendar heatmap, holidays CRUD, balances tab with audited adjustments · depends: D-18 · done when: widget test · files: `features/leaves/`
- [x] D-20 · Settings shell (tabs) + Sites & geofences editor (list + map, drag center, radius 50–300, coords, methods, out-of-zone policy, accuracy limit) + widget test · depends: D-07 · done when: matches `Settings.dc.html`; saved radius read back from DB · files: `features/settings/sites/`
- [x] D-21 · Settings: Shifts editor (night shifts, grace, breaks, work days) · depends: D-20 · done when: CRUD works; validation tests · files: `features/settings/shifts/`
- [x] D-22 · Settings: Leave policies editor (accrual, carry-over, expiry, attachment, approval path) · depends: D-20 · done when: CRUD works · files: `features/settings/leave_policies/`
- [x] D-23 · Settings: Roles & permissions, Anti-cheat, Company profile (name, logo, language, timezone, weekend) · depends: D-20 · done when: changes persist + audited · files: `features/settings/`
- [x] D-24 · Reports (basic): catalog, filters, preview chart + table for monthly attendance / lateness & absence / leave balances, Excel export · depends: D-07, A-23 · done when: matches `Reports.dc.html`; exported xlsx opens with Arabic · files: `features/reports/`
- [x] D-25 · Super Admin (basic): Tenants KPIs + table (plan, seats bar, status, renewal), tenant detail (usage, support grants), create tenant · depends: D-07, A-27 · done when: matches `Tenants.dc.html`; no employee data visible · files: `features/super_admin/`
- [x] D-26 · Responsive/a11y/dark/en pass + `flutter build web --release` (try `--wasm`) + bundle size + README deployment notes · depends: D-09…D-25 · done when: build OK, sizes logged · files: `Dashboard/README.md`
- [x] D-27 · Step 3 wrap: analyze + tests green, theme sync OK, deviations + OPEN_QUESTIONS, summary updated, report · depends: D-26 · done when: owner review requested · files: `TASKS.md`, `Dashboard/docs/`
- [!] D-28 · Apply approved design v2.1 "navy + coral" to the dashboard UI (theme tokens already updated in `lib/core/theme/` — `c.cta`, `c.onCta`, `c.sidebar`, `c.onSidebar`, `c.sidebarMuted`, `c.sidebarActive`; FilledButton is coral by theme): (1) Sidebar navy (`c.sidebar` bg, `c.onSidebar` text, `c.sidebarMuted` inactive, active item `c.sidebarActive` + small coral dot, logo = coral circle with navy icon, user card on `c.sidebarActive`); (2) any hand-built primary button that uses `c.primary` as fill → `c.cta`/`c.onCta`; (3) Overview: hero "now" card on navy (white 142/168 big number in `HrType.displayStat` scaled up, segmented status bar + legend on navy), branch card becomes "الحضور حسب الفرع" rows (name + meta, stacked present/late/absent bar, count) — see `design/screens/Overview.dc.html`; (4) LiveAttendance: "آخر التسجيلات" feed panel navy with coral time column, geofence circle coral, office marker navy — see `design/screens/LiveAttendance.dc.html`; (5) check every page in light + dark against `design/screens/*.dc.html` · depends: D-27 · done when: `flutter analyze` clean, tests green (update goldens if any), `tool/check_theme_sync.sh` passes, owner reviews screenshots of Overview, LiveAttendance, Employees in light/dark · files: `Dashboard/lib/app/shell/sidebar.dart`, `Dashboard/lib/features/overview/presentation/`, `Dashboard/lib/features/attendance/presentation/`, `Dashboard/lib/core/widgets/` · blocked: deferred by owner (4 Dec 2026) — the Flutter dashboard stays as the reference (D18); the React app in Step 6 implements design v2.1

## Step 4 — Integration pass (local Supabase + seed)

- [ ] I-01 · Local runbook + script: `supabase start`, seed, write both apps' `env/dev.json`, run mobile + web · depends: A-33, M-34, D-27 · done when: both apps log in with seed users · files: `README.md` (root), `tool/dev_up.sh`
- [ ] I-02 · Flow: mobile check-in → Dashboard LiveAttendance + Overview counters via Realtime within seconds · depends: I-01 · done when: verified manually + logged · files: fixes as needed
- [ ] I-03 · Flow: out-of-zone exception → mobile Approvals + Dashboard → decision updates employee's day on mobile · depends: I-01 · done when: verified + logged
- [ ] I-04 · Flow: leave request → manager approves (mobile) → HR approves (Dashboard) → balance/calendar update both apps + push · depends: I-01 · done when: verified + logged (push if FCM available)
- [ ] I-05 · Flow: missing check-out → cron auto-close → regularization on mobile → approve on mobile or Dashboard · depends: I-01 · done when: verified (cron function invoked with fixed clock) + logged
- [ ] I-06 · Flow: HR edits site radius in Settings → next mobile check-in uses new radius · depends: I-01 · done when: verified + logged
- [ ] I-07 · Flow: Excel import → invite email (Inbucket) → mobile sign-in with company code → device bound → HR resets device in EmployeeProfile · depends: I-01 · done when: verified + logged
- [ ] I-08 · Flow: Super Admin creates tenant → company admin sets sites/shifts → employee uses mobile; tenant A never sees tenant B · depends: I-01 · done when: verified + logged
- [ ] I-09 · Mobile `integration_test`: login → check-in → receipt; leave request · depends: I-02, I-04 · done when: runs green on simulator against local stack · files: `hrapp/integration_test/`
- [ ] I-10 · Dashboard widget/integration tests for bulk approve, geofence edit, import · depends: I-04, I-06, I-07 · done when: green · files: `Dashboard/test/`, `Dashboard/integration_test/`
- [ ] I-11 · `docs/E2E_CHECKLIST.md` in both projects (manual script for every live link) · depends: I-02…I-08 · done when: checklist walked once, results logged · files: `hrapp/docs/E2E_CHECKLIST.md`, `Dashboard/docs/E2E_CHECKLIST.md`
- [ ] I-12 · Step 4 wrap: summary updated, blockers listed, report · depends: I-09, I-10, I-11 · done when: owner review requested
- Note: live link "evaluation cycle" needs Phase 2 UI → covered by P2-I01.

## Step 5a — Phase 2 (projects & timesheets, daily report, field visits, monthly evaluation)

Backend
- [ ] P2-A01 · Projects/timesheets RPCs: timer start/stop, entries CRUD, submit, review (approve/reject), utilization aggregate + pgTAP · depends: I-12 · files: `migrations/`, `tests/`
- [ ] P2-A02 · Daily report + presence status RPCs + pgTAP · depends: I-12
- [ ] P2-A03 · Site visits: field check-in/out via `attendance-check` (site_id), visit close, photo/signature storage paths + pgTAP · depends: I-12
- [ ] P2-A04 · Evaluation cycle RPCs: open (weights snapshot), stage transitions, submit self/manager, calibrate, publish → results, reminders + pgTAP · depends: A-24, I-12
- [ ] P2-A05 · QR + Wi-Fi check-in methods (Q16) in `attendance-check` + tests · depends: I-12
- [ ] P2-A06 · BACKEND_API.md update for all P2 RPCs · depends: P2-A01…A05

Mobile
- [ ] P2-M01 · Projects screen: running timer card, week bars, my projects with budget use (`Projects.dc.html`) · depends: P2-A01
- [ ] P2-M02 · Timesheet entry/edit/submit · depends: P2-M01
- [ ] P2-M03 · DailyReport + presence status (`DailyReport.dc.html`) · depends: P2-A02
- [ ] P2-M04 · Field visits: site check-in/out, photo (image_picker, < 300 KB), note, client signature; camera usage strings · depends: P2-A03
- [ ] P2-M05 · Manager FieldMap: last check-in per field employee + today's visits (`FieldMap.dc.html`) · depends: P2-A03
- [ ] P2-M06 · Evaluations: breakdown by formula, 6-month trend, manager note, self-assessment when stage = self (`Evaluations.dc.html`) · depends: P2-A04
- [ ] P2-M07 · TeamEvaluation: auto scores read-only, 1–5 ratings, notes, draft/submit, total (`TeamEvaluation.dc.html`) · depends: P2-A04
- [ ] P2-M08 · QR / Wi-Fi check-in on mobile · depends: P2-A05

Dashboard
- [ ] P2-D01 · HRProjects: KPIs, projects table with budget bars + status (`HRProjects.dc.html`) · depends: P2-A01
- [ ] P2-D02 · Project members/allocation, timesheets review, utilization by department · depends: P2-D01
- [ ] P2-D03 · HREvaluations: cycle stepper, open cycle, criteria & weights editor (also Settings tab) · depends: P2-A04
- [ ] P2-D04 · HREvaluations: distribution, managers' progress + reminders, calibration, publish, PIP/development plans · depends: P2-D03
- [ ] P2-D05 · More reports (overtime, project hours, evaluation distribution) + PDF export (Arabic shaping, RTL) · depends: P2-D02, P2-D04
- [ ] P2-D06 · Audit log UI (filterable, read-only) · depends: I-12

Integration
- [ ] P2-I01 · Flow: evaluation cycle opened in Dashboard → self (mobile) → manager rating (mobile) → calibrate/publish (Dashboard) → visible on mobile · depends: P2-M06, P2-M07, P2-D04
- [ ] P2-I02 · Flows: timesheets, daily report, field visits end-to-end; E2E_CHECKLIST + integration tests updated; Phase 2 wrap + report · depends: P2-I01, P2-M01…M08, P2-D01…D06

## Step 5b — Phase 3 (annual + 360°, billing, payroll export)

- [ ] P3-A01 · Annual evaluation + 360° (peer evaluations, monthly roll-up, next-year goals) RPCs + pgTAP · depends: P2-I02
- [ ] P3-A02 · Billing: `PaymentProvider` interface (Q10) in Edge Functions, subscription lifecycle, invoices, seat limits enforced · depends: P2-I02
- [ ] P3-A03 · Payroll export (attendance/leave/overtime summary per period, CSV/XLSX) · depends: P2-I02
- [ ] P3-M01 · Annual + 360° evaluation on mobile · depends: P3-A01
- [ ] P3-M02 · Mobile polish + extra personal reports · depends: P2-I02
- [ ] P3-D01 · Annual + 360° in HREvaluations · depends: P3-A01
- [ ] P3-D02 · Plans & subscriptions (`Plans.dc.html`, `[PRICE]` placeholders) · depends: P3-A02
- [ ] P3-D03 · Payroll export UI · depends: P3-A03
- [ ] P3-D04 · Company onboarding wizard (create tenant → admin invite → sites & shifts → import) · depends: D-25, D-13
- [ ] P3-D05 · Advanced reports (turnover, visits report, utilization trends) · depends: P2-D05
- [ ] P3-I01 · Phase 3 integration flows + E2E_CHECKLIST + tests · depends: P3-M01…P3-D05
- [ ] P3-I02 · Phase 3 wrap + final report · depends: P3-I01

## Step 6 — React web app (`web/`, spec: `web/PROMPT.md`; decisions D18–D21)

> Design v2.1 "navy + coral" (`web/design/screens/*.dc.html`, tokens `web/design/tokens.css`). `Dashboard/` (Flutter) stays as the behaviour reference until parity (D18) — port the behaviour (`Dashboard/lib/features/*/data/`), not the code.
> Gate for every W task: `pnpm typecheck && pnpm lint && pnpm test && pnpm build` (bundle size logged) + Playwright smoke for touched pages (ar/en, light/dark). Backend tasks: `scripts/db.mjs test` green.
> Contract notes for W tasks: employee import is the `import_employees` RPC (dry run → commit) + `invite-employees` function (not an `employees-import` function); sites are read from `site_list`; never `select=*` on `sites` / `attendance_events` (BACKEND_API §1).

Backend for the web channel (do first)
- [x] A-36 · Web channel schema: `attendance_events.channel` (`mobile|web`, default `mobile`) + index; add `channel` to the Realtime column list and to `attendance_event_locations`; tenant settings `web_check_in_enabled` (default true) + `web_accuracy_limit_m` (null) in the `tenants.settings` default and back-filled; `location_consents.platform` allows `web` · depends: A-32 · done when: migration applies; pgTAP: column/check/default, view exposes channel, publication includes channel and still excludes `position`, consent with `web` accepted; full suite + tenant isolation green · files: `hrapp/supabase/migrations/…_web_channel.sql`, `hrapp/supabase/tests/29_web_channel_schema.test.sql`
- [x] A-37 · `attendance_check(…, p_channel)` + `server_time()` + abuse guard: replace both `_attendance_check` and `attendance_check` (drop old signatures, same order of checks); `web` → reject `web_disabled` when the tenant switch is off, skip device binding (`device_id` null, never files a device request), ignore `p_is_mock`, reject any `p_captured_offline_at` (`offline_not_allowed_web`), use `web_accuracy_limit_m` when set; `mobile` unchanged; max 10 calls per employee per 5 min → `22023 too_many_attempts` (both channels); `server_time()` RPC (authenticated) · depends: A-36 · done when: pgTAP: web accepted inside zone, web rejected when disabled, web never creates a device request, web idempotency, web offline rejected, web accuracy limit, rate limit, all A-18 mobile tests still green; function allowlist test updated · files: `migrations/…_attendance_check_channel.sql`, `tests/30_web_check_in.test.sql`, `tests/28_function_allowlist.test.sql`
- [x] A-38 · HR review of web check-ins: `tenant_today` alert `web_unusual` (default rule — web check-in today by an office/hybrid-office-day employee that was out of zone or had accuracy worse than 100 m; Q to confirm), and a `channel` count in the data the reports use (`attendance_days` web days per employee per month via an RPC or view) · depends: A-37 · done when: pgTAP for the alert + the monthly web-days figure; RLS respected · files: `migrations/…_web_review.sql`, `tests/31_web_review.test.sql`
- [x] A-39 · Docs + seed for the web channel: `BACKEND_API.md` (channel, new params, `web_disabled` / `offline_not_allowed_web` / `too_many_attempts`, `server_time`, settings keys, alert, Edge Function field `channel` for A-19), `supabase/README.md`, seed adds a few `web` check-ins for NILE-TECH so the "ويب" badge shows; renumber the duplicate web questions in `web/docs/OPEN_QUESTIONS.md` (Q18–Q20 → Q29–Q31) after owner OK · depends: A-38 · done when: every new RPC/param/reason documented; `seed` idempotent; suite green · files: `hrapp/docs/BACKEND_API.md`, `hrapp/supabase/README.md`, `hrapp/supabase/seed.sql`, `web/docs/OPEN_QUESTIONS.md`

Foundation
- [x] W-01 · Scaffold `web/`: Vite + React 19 + TS (`strict`, `noUncheckedIndexedAccess`), pnpm (npm fallback), Tailwind v4 with `src/styles/tokens.css` mapped in `@theme` (no hex in components), shadcn/ui init restyled (radius 12/16–20, coral CTA + navy label), ESLint (typescript-eslint, react-hooks, jsx-a11y) + Prettier, Vitest + Testing Library, Playwright, `.env.example` (`VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`), `.env.local` ignored, scripts `typecheck/lint/test/build/e2e`, `tool/web_check.sh` gate · depends: S-01 · done when: gate green on an empty app; build size logged; token-only check (grep for `#` hex in `src/components`) passes · files: `web/package.json`, `web/vite.config.ts`, `web/tsconfig*.json`, `web/src/styles/`, `web/components.json`, `web/eslint.config.js`, `web/playwright.config.ts`, `tool/web_check.sh`
- [x] W-02 · i18n + RTL + formatting: i18next/react-i18next (ar default, en), keys mirroring `Dashboard/lib/l10n/app_ar.arb` names, live `<html lang dir>` switch, persisted language/theme (light/dark/system), self-hosted fonts (`@fontsource/readex-pro` titles/numbers `.num`, `@fontsource/ibm-plex-sans-arabic` body), `format.ts` (Western digits `ar-EG-u-nu-latn`, dates/times in the tenant timezone, durations h:mm) · depends: W-01 · done when: unit tests for formatters + a component test that flips dir/lang; no `left/right` layout utilities (lint rule or grep check) · files: `web/src/app/i18n.ts`, `web/src/locales/{ar,en}.json`, `web/src/lib/format.ts`, `web/src/styles/globals.css`
- [x] W-03 · Supabase client, DB types, errors: `lib/supabase.ts` (publishable key only), types generated from the hosted schema by a new `hrapp/supabase/scripts/gen-types.mjs` (catalog → `web/src/lib/database.types.ts`; no CLI needed — D13), `lib/errors.ts` mapping SQLSTATE + every `reject_reason` / RPC message to ar/en copy, TanStack Query client (keys prefixed by tenant, retry only transient errors) · depends: W-01, A-37 · done when: types compile against real tables/RPCs; unit tests for the error map (every reason in BACKEND_API covered) · files: `web/src/lib/`, `hrapp/supabase/scripts/gen-types.mjs`
- [x] W-04 · Auth + routing: login (company code → `tenant_by_code` → email or phone + password → `jwt.tenant_id` check), forgot password, invite/recovery set-password, claims from the JWT, role redirect (`platform_admin` → `/sa`, hr/company_admin/executive → `/hr`, else `/me`, no tenant → no-access), route guards mirroring RLS, idle timeout, sign-out clears the Query cache; React Router 7 lazy routes · depends: W-02, W-03 · done when: unit tests for the redirect rules + claims parsing; Playwright: demo HR lands on `/hr`, demo employee on `/me`, Super Admin on `/sa`, wrong company message · files: `web/src/features/auth/`, `web/src/app/router.tsx`, `web/src/lib/auth.ts`
- [x] W-05 · Shells + shared components: EmployeeShell (navy top bar — `WebCheckIn.dc.html`), HrShell + navy Sidebar (HR mode; ≥1200 full 264 px, 800–1199 rail, <800 drawer; "حضوري" link to `/me`), SaShell (Sidebar SA mode); StatusChip (dot + word), KpiTile, PageHeader, FilterBar, DataTable (TanStack Table, server-side), MapCard (react-leaflet + OSM), Empty/Error/Skeleton/NoAccess, ConfirmDialog (optional/required note), Toast · depends: W-04 · done when: component tests in ar/en, light/dark; Playwright screenshot of each shell at 1400/1000/600 · files: `web/src/app/layouts/`, `web/src/components/`

Employee portal (first)
- [x] W-06 · Web location consent + geolocation helper: consent screen (same text/version as mobile `LocationConsent`) → insert `location_consents` (`platform='web'`) before any browser prompt; `lib/geolocation.ts` single `getCurrentPosition` (`enableHighAccuracy`, 15 s timeout, `maximumAge: 0`), never `watchPosition`; permission state detection · depends: W-05, A-36 · done when: unit tests with a mocked `navigator.geolocation` (granted/denied/timeout/unavailable); Playwright: no permission prompt before accepting consent · files: `web/src/features/me/consent/`, `web/src/lib/geolocation.ts`
- [x] W-07 · `/me` check-in page — happy path: greeting, date, shift line, status pill, server clock (`server_time()` offset, local tick), minutes to shift start, location result box, coral "سجّل حضورك" / "سجّل انصرافك", "حدّث الموقع", privacy line, map (coral circle, navy office marker, "you" dot), checklist row, navy "الأسبوع ده" card; calls `attendance_check` with `p_channel:'web'`, idempotency key kept per press; receipt + worked-time counter; day row refresh · depends: W-06, A-37 · done when: matches `WebCheckIn.dc.html` main state in ar/en, light/dark; component tests; Playwright with mocked geolocation checks in and out against the hosted seed (Ahmed) and cleans up · files: `web/src/features/me/checkin/`
- [x] W-08 · `/me` check-in — every state: permission not asked / denied (per-browser help) / unavailable / timeout (retry), outside zone (distance; exception reason sheet → `pending_exception`, or reject message by policy), accuracy too weak (desktop Wi-Fi advice), remote day (no circle), already checked in / no check-in, disabled by company (`web_disabled`), offline ("مفيش اتصال، حاول تاني" — no queue), too many attempts; every `reject_reason` in ar/en · depends: W-07 · done when: each state renders as on the board; tests per state (unit + Playwright with mocked geolocation/network) · files: `web/src/features/me/checkin/`
- [x] W-09 · `/me/attendance`: month calendar (dot + label per day, tenant weekend), summary tiles, recent days with channel, regularization request (`submit_regularization`) · depends: W-05 · done when: follows the mobile `Attendance` content with web tokens; tests ar/en · files: `web/src/features/me/attendance/`
- [x] W-10 · `/me/leaves`: balances, my requests (status chips, cancel pending), new request with live `leave_request_preview` (working days, balance after, conflicts, approval path), attachment upload (Storage `attachments`) · depends: W-05 · done when: tests for preview mapping + submit/cancel; Playwright submit + cancel on seed data · files: `web/src/features/me/leaves/`
- [x] W-11 · `/me/notifications`: list (unread dot, mark read), Realtime unread badge in the top bar, deep links into `/me/*` · depends: W-05 · done when: tests; Realtime subscription disposed on leave · files: `web/src/features/me/notifications/`

HR dashboard (order of `Dashboard/PROMPT.md` phase 1)
- [x] W-12 · Overview: navy hero "شغالين دلوقتي" (status bar + legend), KPI by status, "الحضور حسب الفرع" rows, alerts (incl. `web_unusual`), "مستني موافقتك", 14-day on-time vs late chart (Recharts + text summary), branch/department filters in the URL, Excel export (exceljs) · depends: W-05, A-38 · done when: matches `Overview.dc.html`; tests with the real `tenant_today` fixture; Playwright smoke · files: `web/src/features/overview/`
- [x] W-13 · Employees table: server-side search/sort/type segmented/department/branch/pagination 25/50/100 (URL state), today status, device column · depends: W-05 · done when: matches `Employees.dc.html`; tests · files: `web/src/features/employees/`
- [x] W-14 · Employee add/edit form (RHF + Zod: email or phone, work type, hybrid schedule, shift, manager, sites) + invite (function; graceful message while S-04 is blocked) · depends: W-13 · done when: validation tests; live create/update/delete probe as in D-12 · files: `web/src/features/employees/`
- [x] W-15 · Import from Excel (exceljs): template download → upload → `import_employees` dry run (row errors) → commit → invites · depends: W-14 · done when: parser tests (Arabic/English headers, dates, numbers); live dry run · files: `web/src/features/employees/import/`
- [x] W-16 · EmployeeProfile: header with live status, tabs overview / attendance (log: place · distance · method · **channel badge** · status, privacy note) / leaves · depends: W-13, A-36 · done when: matches `EmployeeProfile.dc.html`; tests · files: `web/src/features/employees/profile/`
- [x] W-17 · EmployeeProfile: projects / evaluations / audit tabs + edit + reset device / approve pending device (confirm, audited) · depends: W-16 · done when: tests · files: same
- [x] W-18 · LiveAttendance: map (coral circles, points by result), navy live feed with coral times and "ويب" badge, Realtime (tenant + today, unsubscribe on leave), site picker · depends: W-05, A-36 · done when: matches `LiveAttendance.dc.html`; Realtime refresh test; live check that a web check-in appears with the badge · files: `web/src/features/attendance/`
- [x] W-19 · LiveAttendance tabs: monthly log, regularizations, exceptions with approve/reject + note · depends: W-18 · done when: tests · files: same
- [x] W-20 · HRLeaves requests: table, conflicts, bulk approve/reject (HR stage only) · depends: W-05 · done when: matches `HRLeaves.dc.html`; bulk tests · files: `web/src/features/leaves/`
- [x] W-21 · HRLeaves: month heatmap, holidays CRUD, balances tab (audited adjustments), policies link · depends: W-20 · done when: tests · files: same
- [x] W-22 · Settings shell + sites & geofences editor (list + map, drag centre, radius 50–300, coordinates, methods, out-of-zone policy, accuracy limit) · depends: W-05 · done when: matches `Settings.dc.html`; live update probe (reverted) · files: `web/src/features/settings/`
- [x] W-23 · Settings: shifts (night/flexible) + leave policies (accrual tiers, carry-over, expiry, approval path) · depends: W-22 · done when: tests · files: same
- [ ] W-24 · **Dropped by the owner 2026-12-06 — tabs removed from the web; don't build unless asked again.** Settings: roles & permissions, anti-cheat (**web check-in on/off + web accuracy limit**), company profile, audit log (read-only, filterable) · depends: W-22, A-36 · done when: tests; live settings probe (reverted) · files: same
- [x] W-25 · Reports (MVP): monthly attendance (+ web days column), lateness & absence, leave balances; filters in the URL; Excel export · depends: W-05, A-38 · done when: matches `Reports.dc.html`; builder unit tests; xlsx round-trip test · files: `web/src/features/reports/`
- [ ] W-26 · Super Admin: tenants (KPIs, table, seats bar, status filter), tenant detail (usage, counts, support grants, suspend/activate, change plan), create tenant + admin invite · depends: W-05 · done when: matches `Tenants.dc.html`; no employee data shown; tests with the real fixture · files: `web/src/features/super_admin/`

Wrap, integration, later phases
- [ ] W-27 · Accessibility / responsive / dark pass + Playwright smoke of every page (ar/en, light/dark, 1400/1000/600) + build/bundle report + `web/README.md` (run, env, demo logins, deploy: SPA rewrite, cache headers; Q14/Q20) · depends: W-07…W-26 · done when: axe checks pass in Playwright, smoke green, sizes logged · files: `web/README.md`, `web/e2e/`
- [ ] W-28 · Integration with the web app in place of the Flutter dashboard: every "Live links between apps" flow + employee web check-in → LiveAttendance "ويب" badge within seconds + out-of-zone web check-in → manager approves on mobile; `web/docs/E2E_CHECKLIST.md` · depends: W-27, M-34, I-01 · done when: checklist walked and logged · files: `web/docs/E2E_CHECKLIST.md`, `web/e2e/`
- [ ] W-29 · Step 6 wrap + parity report (React vs `Dashboard/`) → owner decides whether to retire `Dashboard/` (D18) · depends: W-28 · done when: owner review requested; deviations + open questions recorded in all three projects · files: `TASKS.md`, `web/docs/`
- [x] W-30 · HRProjects (Phase 2) as in `Dashboard/PROMPT.md` · depends: W-29, P2-A01 · done when: matches `HRProjects.dc.html` · files: `web/src/features/projects/`
- [x] W-31 · HREvaluations (Phase 2/3) · depends: W-29, P2-A04 · done when: matches `HREvaluations.dc.html` · files: `web/src/features/evaluations/`
- [ ] W-32 · Plans & subscriptions (Phase 3) · depends: W-29, P3-A02 · done when: matches `Plans.dc.html` · files: `web/src/features/super_admin/plans/`

## Step 7 — Web: projects, timesheets, evaluations, reports, salaries (owner request 6 Dec 2026)

Owner asked (6 Dec 2026) to finish these web modules now, add **salaries** with role-based visibility, push and redeploy as each lands. Brings forward P2-A01/A04 (backend), W-25/W-30/W-31 and a salary module (owner approval of the schema addition is the request itself; full payroll — tax/insurance engines — stays out of scope). Visibility (decision S7-1): **HR / company admin** — everything, edit; **executive** — read-only dashboards and reports, salary *totals by department only* (no per-person pay); **project manager** — own projects (members, tasks) + review timesheets on them; **team lead / direct manager** — review direct reports' timesheets, rate direct reports; **employee** — own projects/timesheet, self-assessment, own published result, own published payslips; **super admin** — none of these.

- [x] B-01 · Projects & timesheets backend: `project_summary()` (hours logged/approved vs budget, members, health), `decide_timesheets(ids, approve, note)` (PM of the project, direct manager or HR; submitted only), `submit_timesheet_week(week_start)`, `utilization_by_department(month)` + pgTAP · depends: A-07 · done when: pgTAP green on hosted DB; BACKEND_API updated; types regenerated · files: `hrapp/supabase/migrations/…_projects_timesheets.sql`, `tests/32_*.test.sql`
- [x] B-02 · Evaluations backend: `open_evaluation_cycle(type, period, deadlines)` (weights snapshot, self + manager rows), `advance_evaluation_cycle(id)`, `submit_evaluation(id, scores, notes)` with auto scores (discipline from attendance, projects from approved timesheets), `calibrate_result`, `publish_evaluation_cycle` → `evaluation_results`, `evaluation_cycle_progress(id)` + pgTAP · depends: A-08 · done when: pgTAP green; BACKEND_API; types · files: `…_evaluation_flow.sql`, `tests/33_*.test.sql`
- [x] B-03 · Salaries backend: `employee_compensation` (history: base, allowances, currency, effective_from), `payroll_runs` (month, status draft/approved/published) + `payslips` (base, allowances, overtime pay, absence/late/unpaid-leave deductions, adjustments, net); RLS per S7-1; `generate_payroll_run(month)` from attendance + leaves, `adjust_payslip`, `approve/publish_payroll_run`, `payroll_department_totals(month)` (executive) + pgTAP incl. visibility · depends: A-18, A-19(leave flow) · done when: pgTAP green incl. "manager/employee can't read others' pay"; BACKEND_API; types · files: `…_salaries.sql`, `tests/34_*.test.sql`
- [x] B-04 · Report RPCs: `report_monthly_attendance`, `report_lateness_absence`, `report_overtime`, `report_leave_balances`, `report_project_hours`, `report_evaluation_distribution`, `report_turnover` (HR + executive) + pgTAP · depends: B-01, B-02 · done when: pgTAP green; BACKEND_API; types · files: `…_reports.sql`, `tests/35_*.test.sql`
- [ ] W-30 · HRProjects + timesheets (web): KPIs, projects table with budget bars + health, create/edit project, members & allocation, tasks, utilization by department, timesheet review queue (approve/reject, bulk) · depends: B-01 · done when: matches `HRProjects.dc.html`; tests · files: `web/src/features/projects/`
- [ ] W-31 · HREvaluations (web): cycle stepper, open cycle, criteria & weights, distribution, managers' progress, calibration, publish · depends: B-02 · done when: matches `HREvaluations.dc.html`; tests · files: `web/src/features/evaluations/`
- [ ] W-25 · (moved here) Reports: the seven reports of `Reports.dc.html`, filters in the URL, Excel export, insight line · depends: B-04 · done when: matches `Reports.dc.html`; builder + xlsx tests · files: `web/src/features/reports/`
- [x] W-33 · Salaries (web, HR): compensation per employee (history), payroll run of the month (generate, adjust, approve, publish, Excel), executive view = department totals only · depends: B-03 · done when: tests incl. role gating · files: `web/src/features/payroll/`
- [x] W-34 · Employee & manager portal (`/me`): my projects + timesheet (timer-free weekly entry, submit), my evaluation (self-assessment + published result), my payslips; managers: team timesheets to review + rate my team · depends: B-01…B-03 · done when: tests; nav per role · files: `web/src/features/me/`
- [x] W-35 · Wrap: e2e smoke of the new pages, BACKEND_API/README, sync `hr-web`, redeploy · depends: W-25, W-30, W-31, W-33, W-34 · done when: build + tests green; site updated

## Step 8 — Leave fixes (owner request 8 Dec 2026)

Owner decisions (8 Dec 2026): (L8-1) balance-tracked types can accrue **daily**: entitlement ÷ days in year for every calendar day employed, from the hire date; days per year, carry-over cap and expiry stay per-type settings HR edits (they differ by country). Annual leave switches to daily. (L8-2) Existing balances are recalculated; leave already taken is kept, so a balance may go **negative** — new requests are blocked until it recovers, and the owner gets the list. (L8-3) Leave types get `allowed_gender` (female / male / all); employees get `gender`, set by HR on the hire form (required for new hires); until set, gender-restricted types are hidden and refused. Existing requests of a restricted type by a male employee are kept and reported, never deleted.

- [x] L-01 · Daily accrual backend: `leave_accrued(type, hired_at, year, on)`, `accrue_daily(tenant, date)` replacing `accrue_month` in `run_daily_jobs`; `accrual.monthly` → `accrual.daily`; annual → daily; recalc current-year balances (used/pending untouched); never-negative check → guard trigger that only blocks new consumption + pgTAP (existing employee, mid-year hire, over-balance request, last day of year, leap year) · done when: pgTAP green on hosted DB (owner OK to apply); BACKEND_API; types · files: `hrapp/supabase/migrations/…_daily_accrual.sql`, `tests/36_daily_accrual.test.sql`
- [x] L-02 · Daily accrual web: policy editor "daily accrual" switch, balances shown with 2 decimals, "accrued so far" wording on daily types + tests · depends: L-01 · files: `web/src/features/settings/`, `web/src/features/me/leaves/`, `web/src/features/leaves/`
- [x] L-03 · Gender backend: `employees.gender`, `leave_types.allowed_gender` (maternity → female, paternity → male, rest all), checks in `_leave_request_preview` / `submit_leave_request`, import column, report of existing mismatched requests + pgTAP · depends: L-01 · files: `…_leave_gender.sql`, `tests/37_leave_gender.test.sql`
- [x] L-04 · Gender web: gender on add/edit employee (required on add), allowed gender in the policy editor, request form filtered by gender + tests; sync `hr-web` · depends: L-03 · files: `web/src/features/employees/`, `web/src/features/settings/`, `web/src/features/me/leaves/`
- [x] L-05 · Employee form: after a page refresh the edit form opened before the manager / department / branch / shift options loaded, so those selects showed "—" (value kept, display lost) and HR re-picked them (owner report 8 Dec 2026). Wait for the options before rendering the form + test · files: `web/src/features/employees/EmployeeFormDialog.tsx`

Site audit (owner request 8 Dec 2026: "review every feature, list what doesn't work, then fix and report"). Automated: pgTAP 37/37 (692), e2e 42 ✓ / 1 opt-in skip, every page × 6 roles on lasthr-henna.vercel.app with no JS errors / failed requests / error alerts; all 35 RPCs the web calls exist; pg_cron jobs succeed (daily accrual ran today).
- [x] L-06 · Auth URLs: Supabase `site_url` is `hr-naser-506b.vercel.app` (behind Vercel SSO, not public) and `lasthr-henna.vercel.app` isn't in the redirect allow-list → reset / invite links land on a site employees can't open. Set site_url to the live site and add its URLs (keep the old entries) · done when: config read back
- [!] L-07 · Email delivery: **deferred by owner (8 Dec 2026)** · no custom SMTP → Supabase's built-in sender only mails the project's team members, 2 emails / hour; demo users are `@*.test` (can't receive) → reset and invite emails never reach employees. Needs an SMTP provider + credentials from the owner · blocked: owner
- [!] L-08 · Invite: **deferred by owner (8 Dec 2026)** · Edge Function `invite-employees` isn't deployed (HTTP 404) → newly added employees never get an account / password; the access token in `.env` lacks the edge-functions permission → owner deploys or gives a token with it; function reviewed 8 Dec (HR-only via invitable_employees, links user_id; also needs L-07 to send)
- [!] L-09 · Invite without email: **deferred by owner (8 Dec 2026)** · until SMTP exists, let HR get the employee's set-password link (copy / WhatsApp) from the invite dialog · needs owner OK (design + it returns a sign-in link to HR)
- [ ] L-10 · Vercel project `hr` (builds the monorepo, hr-ecru-eight.vercel.app) has no Supabase env vars → blank page; owner: add env vars or delete the project
- [ ] L-11 · Super Admin pages (/sa companies, plans) are still "قريبًا" placeholders = W-26 / W-32 (not broken, not built)
- [ ] L-12 · Mobile app (Flutter) leave-type list isn't filtered by gender (server already refuses with gender_not_allowed)
