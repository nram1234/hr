# PROMPT — HR SaaS: backend + mobile app

> Open your coding agent (e.g. Claude Code) **inside `hrapp/`** and paste everything below the line.
> Part A builds the Supabase backend (used by this app and by `../Dashboard`). Part B builds the Flutter app. Do Part A first.

---

You are a senior backend + Flutter engineer. This folder (`hrapp/`) is a Flutter project for a multi-tenant HR SaaS. Read `CLAUDE.md` first.

# Part A — Supabase backend (`hrapp/supabase/`)

You are a senior backend engineer. Build the **Supabase backend** for a multi-tenant HR SaaS in `supabase/` (inside this `hrapp/` folder — the web dashboard in `../Dashboard` uses the same backend). Read these first and treat them as the spec:

- `docs/ANALYSIS.ar.md` — approved analysis (Arabic). Scope source of truth.
- `docs/DECISIONS.md` — locked decisions (Supabase, Flutter mobile + Flutter Web, Riverpod).
- `docs/OPEN_QUESTIONS.md` — undecided items; use the listed defaults and keep them **configurable per tenant**, never hardcoded.
- `design/README.md` + screens in `design/screens/` (mobile) and `../Dashboard/design/screens/` (web dashboard) — they show every field both apps need. Sample data in the screens (`renderVals()`) is good seed data.

## A0. Setup

- `supabase init` inside `hrapp/` (if not present). Postgres 15+, extensions: `postgis`, `pg_cron`, `pgcrypto`, `pg_net`, `pgtap` (tests).
- Everything as ordered SQL migrations in `supabase/migrations/` — no manual dashboard changes.
- Edge Functions in TypeScript (Deno) in `supabase/functions/`, shared helpers in `functions/_shared/`.
- `.env.example` with every variable; no secrets committed.

## A1. Tenancy and security model (non-negotiable)

- Every business table has `tenant_id uuid not null references tenants(id)` + index, and **RLS enabled with no bypass for `anon`/`authenticated`**.
- Add a **custom access token hook** that puts `tenant_id`, `employee_id`, and `roles` (array) into the JWT. Helper SQL functions: `auth_tenant_id()`, `auth_employee_id()`, `has_role(text)`, `is_manager_of(employee_id)`, `is_super_admin()`.
- Policy pattern: `using (tenant_id = auth_tenant_id() and <role rule>)`. Employees see their own rows; team leads see their direct reports (recursive is not needed in v1: direct reports only); HR and company admin see the whole tenant; executives read-only dashboards/reports.
- **Super Admin** (SaaS owner) is not a tenant user: table `platform_admins(user_id)`. Super Admin can read `tenants`, `subscriptions`, usage aggregates — **not** employee data. Employee data access only through `support_access_grants` (granted by a company admin, time-boxed, scope-limited, every read audited).
- Location privacy: raw coordinates visible only to the employee, their direct manager and HR. A `pg_cron` job nulls raw `lat/lng` older than **90 days** (configurable per tenant) and keeps only `distance_m`, `site_id`, `result`.
- `audit_log` trigger on sensitive tables (employees, devices, attendance corrections, leave decisions, evaluations, settings, roles, support grants): actor, action, entity, before/after jsonb, at.

## A2. Schema (create all; columns are minimums — add what the screens need)

Enums: `work_type (office, remote, field, hybrid)`, `app_role (employee, team_lead, project_manager, hr, company_admin, executive)`, `day_status (present, late, absent, leave, remote, field, holiday, half_day, weekend, pending)`, `check_method (gps, qr, wifi, manual)`, `event_result (accepted, rejected, pending_exception)`, `request_status (pending_manager, pending_hr, approved, rejected, cancelled)`, `cycle_type (monthly, annual, project)`, `cycle_stage (open, self, manager, calibration, published, closed)`.

Core:
- `tenants` (name, code unique e.g. `NILE-TECH`, country, timezone, default_locale, weekend_days int[] default `{5,6}` = Fri,Sat, logo_path, brand_color nullable, status, plan_id, trial_ends_at, settings jsonb: grace defaults, geofence defaults (radius 100, accuracy_limit 50, out_of_zone_policy), location_retention_days 90, evaluation weights {projects:40,kpis:25,discipline:20,behavior:15}).
- `branches`, `departments` (min_presence int nullable — minimum staff present for leave conflict checks), `employees` (user_id → auth.users, employee_no, full_name_ar, full_name_en, email, phone, job_title, department_id, branch_id, manager_id, work_type, hybrid_schedule jsonb {sun:'office',…}, shift_id, hired_at, status, avatar_path), `user_roles` (tenant_id, user_id, role).
- `shifts` (name, start_time, end_time, crosses_midnight, grace_minutes, break_minutes, work_days int[]), `employee_shifts` (effective ranges).
- `sites` (name, kind branch|client|other, `location geography(Point,4326)`, radius_m 50–300, client_name, project_id nullable, allowed_methods check_method[], out_of_zone_policy reject|exception, wifi_bssids text[], qr_secret, active).
- `devices` (employee_id, device_hash, platform, model, os_version, status active|pending|revoked, approved_by, approved_at) — one active device per employee.
- `location_consents` (employee_id, text_version, accepted_at, platform).

Attendance:
- `attendance_events` (employee_id, kind in|out, `server_time timestamptz default now()`, client_time, `position geography(Point)` nullable, accuracy_m, distance_m, site_id, method, device_id, is_mock, captured_offline_at, uploaded_late bool, idempotency_key unique, result, reject_reason, exception_reason, decided_by, decided_at).
- `attendance_days` (employee_id, work_date, shift_id, status day_status, first_in, last_out, worked_minutes, late_minutes, early_leave_minutes, overtime_minutes, break_minutes, auto_closed bool, needs_regularization bool) unique (employee_id, work_date).
- `regularization_requests` (employee_id, work_date, requested_in, requested_out, reason, status, approver_id, decided_at, note).
- `site_visits` (employee_id, site_id, check_in_event, check_out_event, duration_minutes, photo_path, note, client_signature_path, completed bool).
- `presence_status` (employee_id, status available|meeting|break, updated_at) for remote workers.

Leaves:
- `leave_types` (code, name_ar, name_en, paid, requires_attachment, requires_hr_approval, counts_weekends bool, accrual jsonb {per_year, by_service_years:[{years,days}], monthly:bool}, carry_over_max, expires_after_months, color_role).
- `leave_balances` (employee_id, leave_type_id, year, entitled, carried, used, pending) — `available` as generated column.
- `leave_requests` (employee_id, leave_type_id, start_date, end_date, half_day, working_days (computed server-side excluding weekend + holidays), reason, attachment_path, status, manager_id, manager_decided_at, hr_id, hr_decided_at, decision_note).
- `holidays` (tenant_id, date, name_ar, name_en).

Work:
- `projects` (name, client_name, start_date, end_date, hours_budget, status), `project_members` (role, allocation_pct), `tasks`, `timesheet_entries` (employee_id, project_id, task_id, work_date, minutes, source timer|manual, started_at, ended_at, status draft|submitted|approved|rejected, reviewer_id), `daily_reports` (employee_id, work_date, plan jsonb [{text, done, project_id}], done_text, blockers).

Evaluations:
- `evaluation_criteria` (name_ar, name_en, group projects|kpis|discipline|behavior, weight, kind auto|manual, active).
- `evaluation_cycles` (type, period_start, period_end, stage, weights jsonb snapshot, opened_by, deadlines jsonb).
- `evaluations` (cycle_id, employee_id, evaluator_id, kind self|manager|calibration|peer, scores jsonb, auto_scores jsonb, total numeric, notes, development_plan, status draft|submitted).
- `evaluation_results` (cycle_id, employee_id, final_total, band, published_at).

Platform & comms:
- `plans`, `subscriptions` (tenant_id, plan_id, seats, status trial|active|past_due|suspended|cancelled, current_period_end, provider, provider_ref), `invoices`, `usage_snapshots` (daily employee count per tenant).
- `notifications` (user_id, type, title_ar, title_en, body_ar, body_en, data jsonb, read_at), `push_tokens` (user_id, token, platform).
- `audit_log`, `support_access_grants`, `platform_admins`.

## A3. Server logic

Edge Function **`attendance-check`** (the most important piece):
1. Input: kind, lat, lng, accuracy, is_mock, method, device_hash, client_time, idempotency_key, optional captured_offline_at, optional qr payload / wifi bssid, optional exception_reason.
2. Verify JWT → employee; device_hash must match the active device, else reject `device_not_bound` (and create a pending device record for HR).
3. Reject if `is_mock`, or `accuracy > tenant limit` (`gps_too_weak`, user can retry).
4. Server time only (`now()`); if `captured_offline_at` present, accept it only if within N hours and mark `uploaded_late = true`.
5. Geofence on the server with PostGIS: nearest allowed site for this employee (branch/hybrid office day → branch sites; field → sites they're assigned to; remote/hybrid-home day → no circle, store position for review). `ST_DWithin(site.location, point, site.radius_m)`; store `distance_m = ST_Distance`.
6. Outside → per site policy: `rejected` or `pending_exception` (notify manager).
7. Upsert `attendance_days` (status present/late using shift + grace; out → worked, early leave, overtime). Return a receipt matching the CheckInSuccess screen (server time, site name, distance, method, status).
8. Idempotent on `idempotency_key` (offline retries must not duplicate).

Other functions / SQL RPCs:
- `leave-request-preview(type, start, end, half_day)` → working days, balance after, conflicts (same team on leave, department `min_presence` breach), approval path. Used by LeaveRequest before submit.
- `submit_leave_request`, `decide_leave_request` (manager → HR when the type requires it; update balances atomically; cancel allowed while pending).
- `decide_regularization`, `decide_attendance_exception`, `approve_device_change`.
- `team_today(manager)` and `tenant_today(branch?, department?)` aggregates for TeamToday / Overview.
- `compute_auto_scores(cycle)` — discipline from attendance (late minutes, absences, missing check-outs), project score from on-time delivery + hours vs budget.
- Employee import: `employees-import` Edge Function accepting parsed rows (validated, dry-run mode returning row errors, then commit) + invite emails.
- Notifications: `notify` function writing `notifications` + sending FCM via HTTP v1 (`FCM_SERVICE_ACCOUNT` secret).

`pg_cron` jobs (per tenant timezone): auto-close missing check-outs at end of day (`auto_closed`, `needs_regularization`, notify), mark absences after shift end + grace, check-in/out reminders, monthly leave accrual + yearly carry-over/expiry, nightly location-retention purge, daily usage snapshot.

Realtime: publish `attendance_events` and `attendance_days` for the web live board (RLS still applies).

Storage buckets (private): `attachments`, `visit-photos`, `signatures`, `avatars`, `tenant-assets`. Policies by `tenant_id/employee_id` path prefix; signed URLs only.

## A4. Seed and tests

- `seed.sql`: demo tenant **نايل تك** (`NILE-TECH`, Africa/Cairo, weekend Fri+Sat), branches (المقر · القاهرة الجديدة 30.0285, 31.4913 r=100; فرع المعادي; فرع الإسكندرية), client sites, departments, shifts (صباحي 09:00–17:00 grace 15; مسائي 15:00–23:00), the employees, projects, leaves and evaluations that appear in the designs (أحمد سمير, محمد علي, كريم مجدي, منى خالد, نور عادل, سارة محمود, هالة رمضان …), plus one Super Admin and a second tenant to prove isolation.
- pgTAP tests in `supabase/tests/`: (1) a user of tenant A cannot select/insert/update any row of tenant B in every table; (2) employee cannot read a colleague's coordinates, manager can read direct reports only, HR whole tenant; (3) Super Admin cannot read employees without a grant; (4) geofence accept at 42 m / reject at 380 m / pending_exception by policy; (5) late/early/overtime math incl. night shift crossing midnight; (6) leave working-days excluding weekend + holidays, balance never negative, conflict detection; (7) idempotent check-in.

## A5. Backend done criteria

- Migrations apply cleanly on a fresh `supabase start`; `supabase test db` green.
- `supabase/README.md` written: how to run locally, env vars, function list with request/response JSON, RLS overview.
- `docs/BACKEND_API.md`: every table, RPC and Edge Function the apps call, with request/response JSON. The web dashboard is built from this file.
- List any decision you had to make that isn't in `docs/DECISIONS.md` at the end of your reply, and add unresolved items to `docs/OPEN_QUESTIONS.md`.

Work in small, reviewable steps: schema → RLS + tests → attendance function → leaves → work/evaluations → cron → seed. Run the tests after each step.

# Part B — Flutter mobile app

Build the **mobile app** in this folder (`hrapp/`, currently the default counter template, app id `com.nrk.hrapp`) for a multi-tenant HR SaaS. One app serves **employees** and **managers** (role-based UI).

## B0. Read first (they are the spec)

1. `CLAUDE.md`, `docs/DECISIONS.md`, `docs/OPEN_QUESTIONS.md` (use the defaults listed there; keep them configurable).
2. `docs/ANALYSIS.ar.md` — scope, roles, rules, workflows (§4, §5, §7, §8).
3. `design/README.md` (screen index + CSS-var → token map), `design/tokens.json`, `design/foundations.dc.html`.
4. Every screen in `design/screens/*.dc.html` and the route table in `design/README.md`. Reproduce layout, spacing, radii, copy (Arabic text is final copy) and states. Sample data in `renderVals()` is only for previews/tests.
5. `supabase/README.md` and `docs/BACKEND_API.md` from Part A.

## B1. Stack (locked)

- Flutter stable (SDK `^3.11.4` as in `pubspec.yaml`), Dart 3, Material 3.
- **Riverpod 3** (`flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`), **Freezed** + `json_serializable`, **go_router**, `build_runner`.
- `supabase_flutter` (auth, Postgrest, Storage, Realtime, Edge Functions).
- **Theme already exists** in `lib/core/theme/` (import `core/theme/theme.dart`): `HrTheme.light()/dark()`, `context.hr`, `HrType`, `HrSpace`, `HrRadius`, `AttendanceStatus`. It needs `google_fonts` (already added to `pubspec.yaml`). Don't hardcode colors/sizes — use these.
- Device: `geolocator` (foreground, on tap only), `device_info_plus`, `flutter_secure_storage`, `connectivity_plus`, `permission_handler`, `flutter_image_compress`.
- Offline queue: `drift` (SQLite) table of pending check-ins with idempotency keys.
- Push: `firebase_messaging` + `flutter_local_notifications` (FCM, see Q12).
- Maps (manager field map): `flutter_map` + `latlong2` (OpenStreetMap, see Q13).
- i18n: `flutter_localizations`, `intl`, ARB files `ar` (default) and `en`. Arabic-Indic digits in Arabic UI where the designs use them.

Pin versions in `pubspec.yaml` to current stable releases; don't add packages beyond these without saying why.

## B2. Architecture

Feature-first Clean Architecture:

```
hrapp/lib/
├── main.dart                 # bootstrap: env, Supabase.initialize, ProviderScope, error zone
├── app/                      # App widget, router (go_router + auth/role/consent guards), shell with tab bar
├── core/                     # theme/ (exists), env, failures/Result, connectivity, permissions, device id, offline queue, logging
│   └── widgets/              # HrStatusChip, HrCard, HrListRow, HrSegmented, HrEmpty, HrError, HrSkeleton, HrTopBar, HrPrimaryButton…
└── features/
    ├── auth/                 # login (company code + email/phone + password), forgot password, device binding
    ├── onboarding/           # location consent (LocationConsent screen) before any OS prompt
    ├── attendance/           # home (3 states), verify (location checks), success, history calendar, regularization, site visits
    ├── leaves/               # balances, requests list, request form with preview, cancel
    ├── work/                 # projects, timer, timesheet, daily report, presence status (Phase 2)
    ├── evaluations/          # my evaluations, self-assessment form (Phase 2)
    ├── notifications/
    ├── profile/              # profile, my location data, device, language, theme, logout
    └── manager/              # approvals, team today, field map, team evaluation
        each: data/ (repositories impl, DTOs) · domain/ (entities, repo interfaces, use cases) · presentation/ (screens, widgets, providers)
```

Rules: widgets never call Supabase directly; providers call use cases/repositories; every async provider exposes loading / data / error and every screen renders the **States** board (skeleton, empty, offline banner, error with retry). Use `EdgeInsetsDirectional` and `start/end` everywhere; test both `ar` and `en`.

## B3. Screens and behavior (build to the designs)

**Auth & onboarding**
- Login: company code → tenant lookup; email or phone + password; show/hide password; keep the session (refresh token in secure storage) so the user stays signed in. **No biometric / face login.** First login binds the device (send `device_hash`); if another device is bound, show the "needs HR approval" state.
- LocationConsent: shown once per consent-text version, **before** the OS permission dialog; store acceptance in `location_consents`. "مش دلوقتي" lets them in but check-in will ask again.

**Home (employee)** — three states from the design:
- *inside zone*: big check-in button with current time, shift line, minutes to shift start.
- *outside zone*: disabled button, distance, alert copy, "اطلب تسجيلًا استثنائيًا" (sends with a reason → `pending_exception`).
- *working*: worked time ticking, progress to shift end, check-out button, shortcuts (daily report, start break).
- Location is read **only** when the screen opens/refreshes and when the user taps (no stream, no background). Show distance + accuracy; the zone map is a light static map (sites from server). Remote/hybrid-home days: no circle — the location is recorded for review + the daily plan.

**Verify → Success**
- Checklist exactly as the design: device bound, server time, inside circle (distance + accuracy), real location (no mock — `Position.isMocked` + root/jailbreak signal). A refresh button re-reads the location. **No selfie, no camera.** On confirm call `attendance-check`. Render the receipt from the server response (server time, site, distance, method, status chip).
- Offline: save to the drift queue with idempotency key and `captured_offline_at`; show the "حضورك اتسجّل على الموبايل" card; auto-sync on reconnect; mark as late upload.
- Errors map to clear Arabic messages (gps_too_weak → move to open sky and retry; device_not_bound; outside zone; server error with retry).

**Attendance history**: month switcher, summary tiles, calendar with status dot + accessible label per day (Sat–Fri week, weekend from tenant), list of recent days; missing check-out → "طلب تصحيح" sheet (time + reason).

**Leaves**: balance hero (annual) + other balances, segmented (my requests / team calendar / holidays), statuses as chips. **LeaveRequest**: type chips with remaining balance, date range, call `leave-request-preview` on change (working days, balance after, conflict warning, approval path), optional note + attachment (required for sick if policy says), submit; cancel while pending.

**Phase 2**: Projects (running timer card, week bars, projects with budget use), timesheet entry/edit/submit, DailyReport (presence status, plan checklist, done, blockers), Evaluations (score breakdown by formula, trend, manager note, self-assessment when cycle stage = self), Field visits (site check-in/out by location, optional photo via `image_picker`, note, client signature).

**Notifications**: grouped list, unread dot, deep links into the right screen; FCM token registration; local reminders for check-in/out from shift times.

**Profile**: work type + schedule, shift, my evaluations, **my location data** (last 90 days of my own check-in records and who can see them), bound device, language (ar/en, instant switch), theme (system/light/dark), logout.

**Manager** (shown when role ∈ team_lead/project_manager/hr; manager tab bar from the design): Approvals (filters; leave with conflict info; out-of-zone exception with distance/accuracy/reason; regularization) with approve/reject + reason; TeamToday (counts bar + list, remind button); FieldMap (last check-in per field employee — **not** live tracking — + today's visits); TeamEvaluation (auto scores read-only, 1–5 ratings, notes, draft/submit, computed total).

## B4. Platform setup

- iOS `Info.plist`: `NSLocationWhenInUseUsageDescription` (Arabic; add `NSCameraUsageDescription` only in Phase 2 for field-visit photos) (Arabic + English via `InfoPlist.strings`), `CFBundleDisplayName` from Q9, Arabic in `CFBundleLocalizations`. **No** "Always" location, no background modes for location.
- Android: `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `POST_NOTIFICATIONS`, `INTERNET`; **no** `ACCESS_BACKGROUND_LOCATION`; `minSdk` ≥ 23; app label from Q9.
- Flavors / env: `dev` and `prod` with `--dart-define-from-file=env/dev.json` (SUPABASE_URL, SUPABASE_ANON_KEY). Never ship the service key.
- App icon + splash: placeholders until Q9 is answered.

## B5. Quality bar

- `flutter analyze` clean (use `flutter_lints` + stricter rules), `dart format`.
- Unit tests for use cases/providers (geofence error mapping, offline queue, leave preview mapping), widget tests for Home (3 states), Verify, LeaveRequest, in **ar and en** and **light and dark**; golden tests for the status chip and tab bar.
- Accessibility: semantics labels on icon buttons, calendar days and status chips; text scales to 1.3 without clipping; tap targets ≥ 44.
- Performance: no location work off-screen; visit photos compressed < 300 KB.

## B6. Phases (deliver in this order, stop after each for review)

1. **MVP**: auth + device binding, consent, home (3 states), verify + success, offline queue, attendance history + regularization, leaves (balances, request with preview, list), notifications, profile, manager approvals + team today, dark mode, ar/en.
2. **Phase 2**: projects + timer + timesheet, daily report + presence, field visits + field map, monthly evaluation (self + manager).
3. **Phase 3**: annual evaluation + 360°, extra reports, any remaining polish.

At the end of each phase: list what was built, what deviates from the designs and why, and any new open question (append to `docs/OPEN_QUESTIONS.md`, and to `../Dashboard/docs/OPEN_QUESTIONS.md` if it affects the web).
