# Backend API — HR SaaS

Contract between the Supabase backend (`hrapp/supabase/`) and both apps (`hrapp/` mobile, `../Dashboard/` web).
Both apps' repositories are written against this file. **Any backend change updates this file in the same commit.**

- Project: hosted Supabase (`SUPABASE_URL`, `SUPABASE_ANON_KEY` = publishable key via `--dart-define-from-file`).
- Schema source: `hrapp/supabase/migrations/` · tests: `hrapp/supabase/tests/` (pgTAP, `scripts/db.mjs test`).
- Last updated: 2026-12-04 (migrations 0001–0031 — web check-in channel, D20).

---

## 1. Conventions

### Auth & claims
- One Supabase Auth user per person. Sign in: `auth.signInWithPassword(email | phone, password)`. Public sign-up is **disabled**; accounts come from HR import/invite or Super Admin onboarding.
- Before sign-in the app resolves the company code with `rpc tenant_by_code` (anon). After sign-in the app must check `jwt.tenant_id == tenant.id`, otherwise sign out with "this account doesn't belong to this company".
- The custom access token hook adds top-level JWT claims:

```json
{ "tenant_id": "uuid", "employee_id": "uuid", "roles": ["employee", "team_lead", "hr"], "platform_admin": false }
```

  - `roles` always contains `employee` for tenant users. Values: `employee, team_lead, project_manager, hr, company_admin, executive`.
  - No `tenant_id` → the user is not an active employee of an active tenant (suspended employee/tenant) → show "no access".
  - `platform_admin: true` → Super Admin (Dashboard `/sa/*`). Super Admins have **no** tenant claims and cannot read tenant tables.
  - Role changes apply at the next token refresh (≤ 1 h). Manager relations and Super Admin status are checked live.
- Who sees what (enforced by RLS — the UI only mirrors it):

| Role | Reads | Writes |
|---|---|---|
| employee | own rows; tenant reference data (branches, departments, shifts, sites, leave types, holidays, projects); `employee_directory`; `leave_calendar` | own consent, presence, timesheets (draft/submitted), daily report, self-evaluation; RPCs below |
| team_lead / project_manager | + direct reports (attendance, leaves, balances, devices, coordinates); PM: own projects' timesheets | decisions via RPCs; PM: own project members/tasks |
| hr, company_admin | whole tenant | employees, structure, policies, sites, shifts, holidays, balances (entitled/carried/adjusted), evaluations; company_admin also roles, company profile, support grants |
| executive | whole tenant, read-only (no coordinates) | — |
| Super Admin | tenants, plans, subscriptions, invoices, usage | platform RPCs (`sa_*`); tenant data only via `support_read` with a grant |

### Calling conventions
- Tables/views: PostgREST (`supabase.from('table').select()`), RLS applies. Use `select=` with explicit columns.
  **Never `select=*` on `sites` or `attendance_events`**: they have columns clients may not read (`qr_secret`, `position`), so `*` fails with 42501 `permission denied`. List the columns from §3.
- RPCs: `supabase.rpc('name', params: {...})`. Parameter names are the SQL names (`p_…`).
- Times are `timestamptz` (ISO 8601, UTC); dates are `YYYY-MM-DD` in the tenant's local calendar; durations are integer minutes.
- IDs are UUID strings. Money is `numeric` with a 3-letter currency.
- JSON keys are snake_case and identical in both apps' Freezed models (`docs/SHARED_MODELS.md`).

### Errors
PostgREST returns `{ "code": "<sqlstate>", "message": "<text>", "details": … }`.

| SQLSTATE | Meaning | Typical messages |
|---|---|---|
| `42501` | not allowed (role, tenant, ownership) | `not allowed`, `not_an_employee`, `waiting for HR`, `no active support grant…` |
| `22023` | invalid request / business rule | `insufficient_balance`, `attachment_required`, `gender_not_allowed`, `request is not pending`, `unknown plan`, `import has N errors` (details = errors JSON), `too_many_attempts` (attendance_check: > 10 calls per employee in 5 min) |
| `23505` | duplicate | one open regularization per day, duplicate company code |
| `23P01` | overlap | overlapping leave requests (also reported by preview as `overlaps_existing`) |
| `23514` | constraint | radius out of range, balance would go negative |

---

## 2. Enums

| Type | Values |
|---|---|
| `work_type` | office, remote, field, hybrid |
| `app_role` | employee, team_lead, project_manager, hr, company_admin, executive |
| `day_status` | present, late, absent, leave, remote, field, holiday, half_day, weekend, pending |
| `check_method` | gps, qr, wifi, manual |
| `event_result` | accepted, rejected, pending_exception |
| `request_status` | pending_manager, pending_hr, approved, rejected, cancelled |
| `cycle_type` | monthly, annual, project |
| `cycle_stage` | open, self, manager, calibration, published, closed |

Text enums (check constraints): tenant `status` trial/active/past_due/suspended/cancelled · employee `status` invited/active/suspended/terminated · device `status` active/pending/revoked, `platform` ios/android · site `kind` branch/client/other, `out_of_zone_policy` reject/exception · attendance `kind` in/out · presence `status` available/meeting/break · project `status` planned/active/on_hold/completed/cancelled · task `status` todo/in_progress/done/cancelled · timesheet `status` draft/submitted/approved/rejected, `source` timer/manual · evaluation `kind` self/manager/calibration/peer, `status` draft/submitted · criteria `criteria_group` projects/kpis/discipline/behavior, `kind` auto/manual.

Day-of-week numbers everywhere = Postgres `extract(dow)`: **0 = Sunday … 5 = Friday, 6 = Saturday**. `hybrid_schedule` keys: `sun mon tue wed thu fri sat` → `"office" | "remote"`.

---

## 3. Tables (PostgREST)

Columns listed are the client-visible ones. `tenant_id` is on every tenant table and is always the caller's tenant (set it on insert; RLS rejects anything else). `created_at`/`updated_at` omitted.

### Tenancy & structure
| Table | Key columns | Notes |
|---|---|---|
| `plans` | id, code, name_ar, name_en, max_employees, price_per_employee, currency, features, sort_order, active | price null = `[PRICE]` (Q2) |
| `tenants` | id, name, name_en, code, country, timezone, default_locale, weekend_days smallint[], logo_path, brand_color, status, plan_id, trial_ends_at, settings jsonb | company admin may update name…settings only |
| `branches` | id, name_ar, name_en, address, active | HR writes |
| `departments` | id, name_ar, name_en, min_presence, active | HR writes |
| `employees` | id, user_id, employee_no, full_name_ar, full_name_en, email, phone, job_title, department_id, branch_id, manager_id, work_type, hybrid_schedule, shift_id, hired_at, gender (female / male / null = not set; HR writes), status, avatar_path | self/manager/HR/exec read; HR writes (not `user_id`) |
| `user_roles` | id, user_id, role | own + HR read; company admin writes |
| `shifts` | id, name_ar, name_en, flexible, start_time, end_time, crosses_midnight (generated), required_minutes, grace_minutes (null = tenant default), break_minutes, work_days smallint[], active | HR writes |
| `employee_shifts` | id, employee_id, shift_id, effective_from, effective_to | dated overrides; no overlaps |
| `sites` | id, branch_id, name_ar, name_en, kind, location (geography — write `SRID=4326;POINT(lng lat)`; **read sites from the `site_list` view**, which adds `lat`, `lng`), radius_m 50–300, address, client_name, project_id, allowed_methods check_method[], out_of_zone_policy (null = tenant), accuracy_limit_m (null = tenant), wifi_bssids, active | `qr_secret` never exposed |
| `employee_sites` | employee_id, site_id | field employee ↔ allowed client sites |
| `devices` | id, employee_id, device_hash, platform, model, os_version, app_version, status, requested_at, approved_by, approved_at, revoked_by, revoked_at | read-only; use RPCs |
| `location_consents` | id, employee_id, text_version, accepted_at, platform (`ios`/`android`/`web`), app_version | employee inserts own |

`tenants.settings` (defaults):
```json
{ "grace_minutes": 15,
  "geofence": { "radius_m": 100, "accuracy_limit_m": 50, "out_of_zone_policy": "exception" },
  "offline_window_hours": 12, "location_retention_days": 90,
  "evaluation_weights": { "projects": 40, "kpis": 25, "discipline": 20, "behavior": 15 },
  "web_check_in_enabled": true, "web_accuracy_limit_m": null }
```

### Attendance
| Table | Key columns | Notes |
|---|---|---|
| `attendance_events` | id, employee_id, kind, work_date, server_time, client_time, captured_offline_at, uploaded_late, accuracy_m, distance_m, site_id, method, device_id, is_mock, idempotency_key, result, reject_reason, exception_reason, decided_by, decided_at, decision_note, channel (`mobile`/`web`) | read-only; **no `position`** (see `attendance_event_locations`). For `method = manual` (approved corrections) `server_time` = corrected time |
| `attendance_days` | id, employee_id, work_date, shift_id, status, first_in, last_out, worked_minutes, late_minutes, early_leave_minutes, overtime_minutes, break_minutes, auto_closed, needs_regularization, note | computed server-side, read-only |
| `regularization_requests` | id, employee_id, work_date, requested_in, requested_out, reason, status, approver_id, decided_at, note | via RPCs |
| `site_visits` | id, employee_id, site_id, check_in_event, check_out_event, started_at, ended_at, duration_minutes, photo_path, note, client_signature_path, completed | Phase 2 |
| `presence_status` | employee_id, status, updated_at | employee upserts own |

`reject_reason` values: `device_not_bound, mock_location, location_required, gps_too_weak, outside_zone, no_site_assigned, already_checked_in, no_check_in, offline_too_old, invalid_offline_time, exception_rejected, web_disabled, offline_not_allowed_web`.

### Leaves
| Table | Key columns | Notes |
|---|---|---|
| `leave_types` | id, code, name_ar, name_en, paid, tracks_balance, requires_attachment, requires_hr_approval, counts_weekends, allows_half_day, allowed_gender (female / male / all — a restricted type is refused with `gender_not_allowed` unless `employees.gender` matches; not set = refused), accrual jsonb `{per_year, by_service_years:[{years,days}], daily}` (daily = earns per_year × days employed ÷ days in year, from Jan 1 or the hire date; otherwise the full year is granted on Jan 1), carry_over_max, expires_after_months, max_days_per_request, color_role, sort_order, active | HR writes |
| `leave_balances` | id, employee_id, leave_type_id, year, entitled, carried, adjusted, used, pending, available (generated; may be below zero after a recalculation — then any new consumption is refused with `insufficient_balance`) | HR may set entitled/carried/adjusted (audited); for `daily` types `entitled` is recalculated every day, so HR corrections go in `adjusted` |
| `leave_requests` | id, employee_id, leave_type_id, start_date, end_date, half_day, half_day_part am/pm, working_days, reason, attachment_path, status, manager_id, manager_decided_at, hr_id, hr_decided_at, decision_note, cancelled_at | via RPCs |
| `holidays` | id, date, name_ar, name_en | HR writes |

### Work (Phase 2 UI)
`projects` (id, name, client_name, manager_id, start_date, end_date, hours_budget, status) · `project_members` (id, project_id, employee_id, role, allocation_pct, joined_on, left_on) · `tasks` (id, project_id, title, assignee_id, status, due_date, estimate_minutes, completed_at) · `timesheet_entries` (id, employee_id, project_id, task_id, work_date, minutes, source, started_at, ended_at, note, status, reviewer_id, reviewed_at, review_note) · `daily_reports` (id, employee_id, work_date, plan `[{text, done, project_id}]`, done_text, blockers, submitted_at).

### Evaluations (Phase 2/3 UI)
`evaluation_criteria` (id, name_ar, name_en, criteria_group, weight, kind, sort_order, active) · `evaluation_cycles` (id, type, name, project_id, period_start, period_end, stage, weights, deadlines, opened_by, opened_at, published_at, closed_at) · `evaluations` (id, cycle_id, employee_id, evaluator_id, kind, scores `{criteria_id: 1..5}`, auto_scores, total, notes, development_plan, status, submitted_at) · `evaluation_results` (id, cycle_id, employee_id, final_total, band, breakdown `{projects, kpis, discipline, behavior}`, manager_note, published_at — employee sees only when published).

### Platform & comms
`subscriptions` (id, plan_id, seats, status, current_period_start, current_period_end, cancel_at, provider, provider_ref) · `invoices` (id, subscription_id, number, amount, currency, status, period_start, period_end, issued_at, paid_at, pdf_path) · `usage_snapshots` (tenant_id, snapshot_date, employee_count, active_employee_count) — company admin + Super Admin read.
`notifications` (id, user_id, type, title_ar, title_en, body_ar, body_en, data `{route, …}`, read_at) — own only; client may update `read_at` only.
`push_tokens` (id, user_id, token, platform ios/android/web, last_seen_at) — own.
`audit_log` (id, tenant_id, actor_user_id, action, entity, entity_id, before, after, context, at) — HR/company admin read; append-only.
`support_access_grants` (id, granted_by, granted_to, scope text[], reason, starts_at, expires_at ≤ 7 days, revoked_at, revoked_by) — company admin inserts/revokes.

Notification `type` values so far: `missing_checkout` (data `{route:"/attendance", work_date}`).

---

## 4. Views

| View | Columns | Who |
|---|---|---|
| `site_list` | all client-visible `sites` columns + lat, lng (security invoker: caller's RLS applies) | every tenant user — use this to read sites |
| `employee_directory` | id, tenant_id, full_name_ar, full_name_en, job_title, department_id, branch_id, manager_id, work_type, avatar_path, status | every tenant user (no email/phone) |
| `attendance_event_locations` | id, tenant_id, employee_id, kind, work_date, server_time, site_id, result, distance_m, accuracy_m, lat, lng, channel | self, direct manager, HR (raw coords kept 90 days) |
| `leave_calendar` | id, tenant_id, employee_id, leave_type_id, start_date, end_date, half_day, status, department_id, manager_id | every tenant user (no reason/attachment) |

---

## 5. RPCs

### Login & device
**`tenant_by_code(p_code)`** — anon. → `null` or
```json
{ "id": "uuid", "code": "NILE-TECH", "name": "نايل تك", "name_en": "Nile Tech", "logo_path": null, "brand_color": null, "default_locale": "ar" }
```

**`bind_device(p_device_hash, p_platform, p_model?, p_os_version?, p_app_version?)`** — employee, after sign-in.
→ `{ "status": "active" | "pending_approval", "device_id": "uuid" }`. First device binds directly; another device creates a pending request for HR.

### Attendance
**`attendance_check(...)`** — employee. Called by the `attendance-check` Edge Function (or directly).
Params: `p_kind` in|out, `p_lat`, `p_lng`, `p_accuracy`, `p_is_mock`, `p_device_hash`, `p_idempotency_key` (≥ 8 chars, client UUID), `p_method` gps (default), `p_client_time?`, `p_captured_offline_at?` (offline queue), `p_exception_reason?` (out-of-zone request), `p_site_id?` (field employee picks a site), `p_platform?`, `p_device_model?`, `p_os_version?` (to file a device request), `p_channel` `mobile` (default) | `web`.
**Web (`p_channel: 'web'`, D20):** `p_device_hash: null`, `p_platform: 'web'`, `p_device_model: '<browser · OS>'`, `p_is_mock: false`, no `p_captured_offline_at`. Rejected with `web_disabled` when the tenant's `web_check_in_enabled` is false; no device binding (never files a device request); `p_is_mock` ignored; offline capture → `offline_not_allowed_web`; `web_accuracy_limit_m` (when set) replaces the accuracy limit. Both channels: more than 10 calls per employee in 5 minutes → `22023 too_many_attempts` (a retried idempotency key returns the receipt and doesn't count).
Order: idempotency → rate limit → web switch → offline window (mobile) → work date (night shifts) → device binding → mock → location → sequence → geofence (branch sites on office days, assigned sites for field, none on remote days) → accuracy (site override) → out-of-zone policy.
→ receipt (also returned for a retried idempotency key):
```json
{ "event_id": "uuid", "kind": "in", "result": "accepted", "reject_reason": null,
  "server_time": "2026-12-03T06:42:10Z", "effective_time": "2026-12-03T06:42:10Z", "work_date": "2026-12-03",
  "uploaded_late": false, "method": "gps", "distance_m": 42.0, "accuracy_m": 8,
  "site": { "id": "uuid", "name_ar": "المقر · القاهرة الجديدة", "name_en": "HQ · New Cairo", "radius_m": 100 },
  "day": { "status": "present", "first_in": "…", "last_out": null, "late_minutes": 0, "worked_minutes": 0,
           "early_leave_minutes": 0, "overtime_minutes": 0 } }
```
`result = pending_exception` when outside the circle, the policy is `exception` and a reason was sent; `rejected` + `reject_reason` otherwise.

**`decide_attendance_exception(p_event, p_approve, p_note?)`** — direct manager or HR → receipt (approved → day recomputed).
**`submit_regularization(p_work_date, p_requested_in?, p_requested_out?, p_reason)`** — employee → `regularization_requests` row (status `pending_manager`, or `pending_hr` if no manager). No future days.
**`decide_regularization(p_request, p_approve, p_note?)`** — direct manager or HR → row; approval inserts manual events and recomputes the day.
**`approve_device_change(p_device, p_approve, p_note?)`** — HR → `devices` row (approve revokes the old active device).
**`reset_device_binding(p_employee)`** — HR → number of devices revoked; next login binds the new phone.

### Leaves
**`leave_request_preview(p_type, p_start, p_end, p_half_day?)`** — employee →
```json
{ "leave_type_id": "uuid", "start_date": "2026-12-13", "end_date": "2026-12-15", "half_day": false,
  "working_days": 3, "tracks_balance": true, "balance_before": 14, "balance_after": 11, "requires_attachment": false,
  "conflicts": [ { "employee_id": "uuid", "full_name_ar": "سارة محمود", "full_name_en": "Sara Mahmoud",
                   "start_date": "2026-12-14", "end_date": "2026-12-14", "status": "approved" } ],
  "team": { "department_id": "uuid", "size": 6, "min_present": 4, "min_presence": 4, "ok": true },
  "approval_path": [ { "step": "employee", "employee_id": "uuid" },
                     { "step": "manager", "employee_id": "uuid", "full_name_ar": "محمد علي", "full_name_en": "Mohamed Ali" },
                     { "step": "hr" } ],
  "errors": [], "can_submit": true }
```
`errors`: `no_working_days, half_day_not_allowed, max_days_exceeded, no_balance, insufficient_balance, overlaps_existing, gender_not_allowed`. When present, `gender_not_allowed` is first. Team = active colleagues in the same department; `min_present` = fewest present on any requested day (requester counted away). Balance year = start date's year.

**`submit_leave_request(p_type, p_start, p_end, p_half_day?, p_half_day_part?, p_reason?, p_attachment_path?)`** — employee → `leave_requests` row. Re-validates; reserves `pending`. Errors (22023): first preview error or `attachment_required`.
**`decide_leave_request(p_request, p_approve, p_note?)`** — manager (at `pending_manager`) or HR (any pending) → row. Types with `requires_hr_approval`: manager approval → `pending_hr`. Approval moves pending → used and marks the working days `leave` in `attendance_days`.
**`hr_bulk_decide_leaves(p_requests uuid[], p_approve, p_note?)`** — HR, only `pending_hr` items → `{ "decided": [uuid], "skipped": [uuid] }`.
**`cancel_leave_request(p_request)`** — own, pending only → row.

### Dashboards
**`tenant_today(p_branch?, p_department?)`** — HR, company admin, executive →
```json
{ "date": "2026-12-03", "total": 168,
  "counts": { "present": 112, "late": 9, "remote": 14, "field": 7, "leave": 12, "absent": 6, "not_yet": 8, "holiday": 0, "weekend": 0 },
  "avg_late_minutes": 18, "remote_with_plan": 12, "field_visits_open": 9, "leave_sick": 3,
  "by_branch": [ { "branch_id": "uuid", "name_ar": "المقر · القاهرة الجديدة", "name_en": "HQ", "on_site": 78, "total": 98 } ],
  "alerts": [ { "type": "mock_location" | "repeated_absence" | "device_change" | "web_unusual", "employee_id": "uuid",
                "full_name_ar": "…", "full_name_en": "…", "at": "…", "count": 3 } ],
  "pending": { …pending_approvals() } }
```
`not_yet` = active, working today, no check-in yet (the absence job turns it into `absent` after shift end + grace).

`web_unusual` = web attempts today by an employee on an office day that were out of zone (`outside_zone` / `pending_exception`) or had accuracy worse than 100 m (`count` = attempts).

**`server_time()`** — any signed-in user → `"2026-12-04T06:42:10.123Z"` (the web check-in clock: keep the offset, tick locally).

**`web_days_by_employee(p_from, p_to)`** — security invoker (RLS decides who is counted) → `[ { "employee_id": "uuid", "web_days": 4 } ]` (distinct accepted web check-in days; monthly report column).

**`tenant_trend(p_days = 14, p_branch?, p_department?)`** — same roles → `[ { "date": "2026-11-16", "on_time": 86, "late": 7 }, … ]` (working days, oldest first; on_time = present + remote + field).
**`pending_approvals()`** — any tenant user (HR → tenant, manager → direct reports) →
`{ "leaves": 12, "leaves_waiting_hr": 5, "regularizations": 5, "exceptions": 3, "timesheets": 21, "devices": 1 }` (`leaves_waiting_hr` and `devices` are null for non-HR).
**`team_today()`** — manager →
```json
{ "date": "2026-12-03", "counts": { "present": 2, "late": 1, "leave": 1, "not_yet": 1 },
  "people": [ { "employee_id": "uuid", "full_name_ar": "…", "full_name_en": "…", "avatar_path": null, "status": "late",
                "first_in": "…", "late_minutes": 21, "site_id": "uuid", "site_name_ar": "المقر", "site_name_en": "HQ",
                "distance_m": 70, "leave_until": null, "shift_start": "09:00:00" } ] }
```

### Projects & timesheets (Step 7 · S7-1 visibility)
**`project_summary(p_month?)`** — HR / company admin / executive see all projects; a project manager sees projects they manage; an employee sees projects they're an active member of →
`[ { id, name, client_name, status, start_date, end_date, hours_budget, manager_id, manager_name_ar, manager_name_en, members, logged_hours, approved_hours, submitted_hours, month_hours, health } ]`. Hours exclude rejected entries; `month_hours` is the month containing `p_month` (0 when null). `health`: `over` (logged > budget, or past end date while active/planned), `risk` (≥ 85 % of budget, or end date within 7 days), else `ok`; completed/cancelled are always `ok`.
**`decide_timesheets(p_entries uuid[], p_approve, p_note?)`** — per entry: HR, the project's manager, or the employee's direct manager; only `submitted`, never your own → `{ "decided": [uuid], "skipped": [uuid] }`. Rejecting without a note → `note_required` (22023).
**`submit_timesheet_week(p_week_start)`** — the caller's `draft`/`rejected` entries with minutes > 0 in `[p_week_start, +7d)` become `submitted` → count.
**`utilization_by_department(p_month)`** — HR / executive (else 42501 `not allowed`) → `[ { department_id, name_ar, name_en, employees, attendance_hours, project_hours, utilization_pct } ]` (active departments with active employees; project hours = non-rejected entries).
Writes to `projects` (HR or `project_manager` role creates; HR or the PM edits), `project_members`, `tasks` (HR or the PM) go through PostgREST; `timesheet_entries` rows are inserted/updated by their owner while `draft`/`rejected` (delete while `draft`).

### Evaluations flow (Step 7)
Scoring: criteria scored 1..5; group score = weighted mean inside the group; points = cycle weight × score / 5; groups with no score drop out and the rest are rescaled to 100. Auto criteria: **discipline** = on-time days / (on-time + late + absent) (≥95 % → 5, ≥90 → 4, ≥80 → 3, ≥70 → 2, else 1); **projects** = approved timesheet hours / attended hours (≥80 % → 5, ≥65 → 4, ≥50 → 3, ≥30 → 2, else 1), only for people on a project in the period. Bands: ≥85 `excellent`, ≥70 `good`, ≥60 `fair`, else `needs_improvement`.
**`open_evaluation_cycle(p_type, p_period_start, p_period_end, p_name?, p_deadlines? {self, manager, calibration}, p_project?)`** — HR → `{ cycle_id, self_forms, manager_forms }`. Weights snapshot from `tenants.settings.evaluation_weights`; a self form per active/invited employee (project members for `project`) and a manager form by the direct manager (project manager for `project`). Starts at stage `self`. Errors: `invalid_period`, `project_not_found`, `cycle_exists` (22023).
**`advance_evaluation_cycle(p_cycle)`** — HR → new stage: `self → manager → calibration` (computes draft `evaluation_results` from submitted manager forms, or the self form for people without a manager) and `published → closed`. `invalid_stage` otherwise.
**`submit_evaluation(p_evaluation, p_scores {criterion_id: 1..5}, p_notes?, p_development_plan?)`** — the evaluator; self/manager forms during `self`/`manager` → `{ id, total, breakdown, auto_scores }`. Errors: `already_submitted`, `stage_closed`, `invalid_scores`, `scores_incomplete` (22023); not the evaluator → 42501. Drafts can be saved with a PostgREST update of `scores/notes/development_plan` while `draft` (only those columns are granted — `total`, `status`, `submitted_at` are set by this RPC alone, migration 036).
**`calibrate_result(p_cycle, p_employee, p_final_total, p_note?)`** — HR during `calibration` → `evaluation_results` row (`calibrated_from` keeps the computed total, `calibrated_by`).
**`publish_evaluation_cycle(p_cycle)`** — HR, from `calibration` → results published (count); notifies each person (`evaluation_published`). Employees then read their own row in `evaluation_results` (managers: their reports'; HR/executive: all).
**`remind_evaluators(p_cycle, p_manager?)`** — HR → managers notified (`evaluation_reminder`) for draft manager forms.
**`evaluation_cycle_progress(p_cycle)`** — HR / executive →
`{ cycle:{…, stage, weights, deadlines}, participants, self:{done,total}, manager:{done,total}, results, source:"results"|"manager", average, distribution:[{range:"<60"|"60-69"|"70-79"|"80-89"|"90+", count}], managers:[{manager_id, name_ar, name_en, department_ar, department_en, team, done, average, overdue}] }`.
**`evaluation_cycle_people(p_cycle)`** — HR / executive → `[ { employee_id, full_name_ar, full_name_en, department_ar, department_en, manager_name_ar, manager_name_en, self_total, manager_total, final_total, calibrated_from, band, published } ]` (calibration table).

### Salaries (Step 7 · S7-1)
Tables: `employee_compensation` (history: `effective_from`, `base_salary`, `housing/transport/other_allowance`, `currency`, `note`; HR writes via PostgREST, audited), `payroll_runs` (`period_month` = 1st of month, `status` draft → approved → published; no amounts), `payslips` (gross, overtime pay, absence / late / unpaid-leave deductions, `adjustments` + note, `net`, `department_id` snapshot). **Who reads:** HR / company admin everything; the employee their own compensation and their own payslips of *published* runs; executive department totals only; managers, PMs and super admin no pay.
Rules (`tenants.settings.payroll` may override): daily = gross / 30, hourly = daily / 8; overtime = hours × hourly × 1.5; absence = days × daily; lateness = late hours × hourly; unpaid leave = approved unpaid working days in the month × daily; hired mid-month → pro-rated by calendar days. Compensation = latest `effective_from` ≤ month end.
**`generate_payroll_run(p_month)`** — HR; creates or regenerates the month's **draft** (adjustments kept) → `{ run_id, payslips, missing_compensation: [employee_id] }`. `run_locked` once approved.
**`adjust_payslip(p_payslip, p_amount ±, p_note)`** — HR, draft only → payslip (`note_required` unless 0, `run_locked`).
**`set_payroll_run_status(p_run, p_status)`** — HR: draft → `approved` (`empty_run` if no payslips), approved → `draft` (reopen) or `published` (notifies `payslip_published`). `invalid_status` otherwise.
**`payroll_department_totals(p_month)`** — HR (any status) / executive (approved or published only; draft → no rows) → `[ { department_id, name_ar, name_en, employees, gross, overtime_pay, deductions, adjustments, net, run_status, currency } ]`.

### Reports (Step 7 · HR / company admin / executive; others 42501)
Common filters: `p_month` (any day in the month), `p_department?`, `p_work_type?`. Terminated people stay in history reports.
**`report_monthly_attendance`** → per employee `{ employee_id, employee_no, full_name_ar/en, department_ar/en, work_type, scheduled_days, present_days, late_days, absent_days, leave_days, remote_days, field_days, worked_hours, overtime_hours }`.
**`report_lateness_absence`** → per employee `{ …, department_id, late_days, late_minutes, absent_days, early_leave_minutes, late_by_dow: int[7] (Sunday first) }`, most late first.
**`report_overtime`** → people with overtime `{ …, overtime_days, overtime_hours, worked_hours }`.
**`report_leave_balances`** (year of `p_month`) → per employee × type `{ …, leave_type_ar/en, entitled, carried, adjusted, used, pending, available }`.
**`report_project_hours`** → per project × employee `{ project_id, project_name, client_name, project_status, hours_budget, employee_id, …, approved_hours, pending_hours, month_hours, total_logged_hours }` (rejected excluded).
**`report_evaluation_distribution(p_cycle?, p_department?, p_work_type?)`** (default: latest cycle with results) → `{ cycle_id, cycle_name, cycle_type, period_start, employee_id, …, final_total, band, breakdown, published }`.
**`report_turnover`** → 12 months ending with `p_month`: `{ period_month, headcount_start, joined, left_count, headcount_end, turnover_pct }` (joiners by `hired_at`, leavers by the audited change to `terminated`).
Salary report: `payroll_department_totals` (above).

### Employees import (HR)
**`import_employees(p_rows jsonb, p_dry_run = true)`** — rows as parsed from the Excel template (strings):
`employee_no, full_name_ar*, full_name_en, email, phone (email or phone required), job_title, department, branch, shift (Arabic or English name), manager (email or employee_no, may be another row), work_type (office|remote|field|hybrid or مكتبي|عن بعد|ميداني|هجين), hired_at (YYYY-MM-DD), gender (female|male or أنثى|ذكر; optional, invalid → `invalid`)`. Max 2000 rows. Roles are not imported.
- dry run → `{ "ok": false, "total": 8, "valid": 1, "errors": [ { "row": 3, "field": "email", "code": "duplicate", "value": "…" } ] }` — codes `required, email_or_phone_required, invalid, duplicate, not_found`.
- commit → `{ "ok": true, "inserted": [ { "row": 1, "employee_id": "uuid" } ] }` (status `invited`); any error → 22023, nothing written.
Then call the `invite-employees` Edge Function with the ids.
**`invitable_employees(p_ids)`** — used by the invite function.

### Super Admin (`platform_admin`)
**`sa_list_tenants(p_search?, p_status?)`** →
```json
{ "kpis": { "active": 43, "active_new_this_month": 5, "trial": 7, "trial_ending_this_week": 3, "employees_total": 6120, "past_due": 1 },
  "rows": [ { "id": "uuid", "name": "نايل تك", "name_en": "Nile Tech", "code": "NILE-TECH", "country": "EG", "status": "active",
              "plan_code": "business", "plan_name_ar": "Business", "plan_name_en": "Business", "seats": 200, "employees_used": 168,
              "subscription_status": "active", "current_period_end": "2027-01-01T00:00:00Z", "trial_ends_at": null, "created_at": "…" } ] }
```
**`sa_tenant_detail(p_tenant)`** → `{ tenant (no settings), plan, subscription, usage: [{date, employees, active}], counts: {employees, branches, sites, check_ins_7d}, invoices: [...], support_grants: [{id, scope, reason, starts_at, expires_at, revoked_at, active}] }`.
**`sa_create_tenant(p_name, p_code, p_admin_name, p_admin_email, p_name_en?, p_country='EG', p_timezone='Africa/Cairo', p_plan_code='starter', p_seats?, p_trial_days=14, p_weekend_days='{5,6}', p_default_locale='ar')`** → `{ "tenant_id", "code", "admin_employee_id" }`; then `invite-employees` with `{ "employee_ids": [admin_employee_id], "tenant_admin": true }`.
**`sa_set_tenant_status(p_tenant, p_status, p_reason?)`** → tenant row. **`sa_change_plan(p_tenant, p_plan_code, p_seats)`** → `{ tenant_id, plan, seats }`.
**`support_read(p_tenant, p_scope, p_limit = 100)`** — scope `employees | attendance | leaves | settings`, requires an active grant; every call audited → JSON rows. **`has_support_grant(p_tenant, p_scope)`** → boolean.

### Claim helpers (usable in filters, mostly internal)
`auth_tenant_id()`, `auth_employee_id()`, `auth_roles()`, `has_role(role)`, `has_any_role(roles)`, `is_hr()`, `is_manager_of(employee_id)`, `is_project_manager_of(project_id)`, `is_super_admin()`.

---

## 6. Edge Functions

All: `POST https://<project>.supabase.co/functions/v1/<name>`, header `Authorization: Bearer <user JWT>`; errors `{ "error": { "code", "message" } }`.

| Function | Status | Request | Response |
|---|---|---|---|
| `invite-employees` | written, **not deployed** (S-04) | `{ "employee_ids": [uuid], "redirect_to"?: url, "tenant_admin"?: true }` | `{ "invited": [{employee_id, user_id}], "skipped": [{employee_id, reason}] }` |
| `attendance-check` | A-19 (mobile step) | same fields as `attendance_check` without `p_` (incl. `channel`) | receipt |
| `notify` | A-25 (mobile step) | internal | — |

---

## 7. Realtime

Publication `supabase_realtime`: `attendance_events` (all columns **except** `position`; includes `channel`), `attendance_days`, `notifications`. RLS applies to subscribers. Subscribe with a `tenant_id=eq.<tenant>` filter (and `work_date=eq.<today>` where possible) and dispose on leave; fetch coordinates from `attendance_event_locations` when a row arrives.

## 8. Storage

Private buckets, signed URLs only. Path `<tenant_id>/<employee_id>/<file>`; tenant assets `<tenant_id>/<file>`.

| Bucket | Limit / types | Read | Write |
|---|---|---|---|
| `attachments` | 10 MB pdf/jpeg/png/heic/webp | owner, direct manager, HR | owner, HR |
| `visit-photos` | 1 MB images | owner, direct manager, HR | owner, HR |
| `signatures` | 512 KB png/svg | owner, direct manager, HR | owner, HR |
| `avatars` | 2 MB images | whole tenant | owner, HR |
| `tenant-assets` | 2 MB images (logo) | whole tenant | HR / company admin |

## 9. Scheduled jobs (pg_cron)

| Job | Schedule | Does |
|---|---|---|
| `hr-attendance-jobs` | every 15 min | close check-ins without check-out after shift end + 4 h (`auto_closed`, `needs_regularization`, notification); mark `absent` after shift end + grace |
| `hr-daily-jobs` | hourly :05 (once per tenant per local day) | null raw coordinates after retention; usage snapshot; open the leave year (Jan 1) with carry-over; daily accrual of `daily` types (`accrue_daily`, recalculated, not audited); expire carried days |
