# Decisions (locked)

| # | Area | Decision | Why |
|---|------|----------|-----|
| D1 | Backend | **Supabase** — Postgres + RLS + PostGIS + Edge Functions (Deno/TS) + Realtime + Storage + Auth | RLS gives hard tenant isolation; `ST_DWithin` checks the geofence on the server; Realtime powers the live attendance board. |
| D2 | Mobile | **Flutter** in `hrapp/` (bundle/app id `com.nrk.hrapp`), one app for employee and manager, role-based UI | Already created; managers are employees too. |
| D3 | Mobile architecture | **Riverpod 3 + Freezed + go_router**, feature-first Clean Architecture (data / domain / presentation) | Matches the team's existing Flutter skills and conventions. |
| D4 | Web | **Flutter Web** in `Dashboard/` (package name `dashboard`) — HR, company admin, executives, and the Super Admin panel (role-based routes in one app) | Same language, theme and models as mobile. |
| D5 | Folders | Two folders only: `hrapp/` (mobile + the Supabase backend in `hrapp/supabase/`) and `Dashboard/` (web dashboard). No shared package: `Dashboard/lib/core/theme` is a copy of `hrapp/lib/core/theme`; models/ARB keys mirror the mobile app. | Owner's choice: keep the repo simple. |
| D6 | Design | Tokens in `design/tokens.json`; font Readex Pro; petrol-teal brand `#0F5D5F`; Arabic-first RTL; light + dark | From the Figma file and the design canvas. |
| D7 | Location | Captured only on check-in/out (`geolocator` foreground request). Raw coordinates kept 90 days, then nulled by a scheduled job. Visible to direct manager + HR only. | Analysis 4.2 + store-review friendliness. |
| D8 | Anti-cheat | Server time only; server-side geofence; mock-location flag from device; GPS accuracy threshold; device binding with HR approval to change; offline queue flagged "late upload". | Analysis 4.1. |
| D9 | Phasing | MVP → Phase 2 → Phase 3 exactly as analysis §10. | Ship attendance + leaves first. |
| D10 | Languages | Arabic (default) + English, via ARB files in each app (same keys). | Analysis §7/§11. |
| D12 | Verification | **Location only.** No selfie, no liveness, no face/biometric login. Check-in = device binding + server time + server-side geofence + mock/accuracy checks. Remote days record the location without a circle. Overrides the selfie parts of the analysis (§2, §4.1, §5, §6, §7). | Owner's decision (3 Dec 2026). |
| D13 | Dev environment | Development runs on the **hosted** Supabase project (no Docker); migrations + pgTAP via `hrapp/supabase/scripts/db.mjs` (CLI-compatible history table). | Owner choice (3 Dec 2026): no Docker/CLI on the dev machine. |
| D14 | Server logic placement | Attendance check, leave flow, aggregates and imports are SQL (security definer RPCs, pgTAP-tested); Edge Functions are thin wrappers or do what SQL can't (Auth admin invites, FCM). | Testable, one place for rules, no trust in the client. |
| D15 | Location privacy | Raw coordinates are not readable from `attendance_events`; only `attendance_event_locations` (self, direct manager, HR). Realtime publishes events without `position`. Audit log never copies coordinates. | Analysis 4.2 / D7. |
| D16 | Super Admin access | Super Admin never reads tenant tables; `support_read()` with an active, scoped grant (max 7 days), every call audited. | Analysis §3, §4.10. |
| D17 | Priority | Dashboard (Step 3) is built before the mobile app (Step 2); shared models/ARB keys are defined in `Dashboard/` first and mirrored to `hrapp/`. | Owner priority (3 Dec 2026). |
| D11 | Text tertiary color | `#66747A` (was `#86949A`) to pass 4.5:1 contrast on white. | Accessibility. |

Change a decision only by editing this file in the same PR, with the reason.
