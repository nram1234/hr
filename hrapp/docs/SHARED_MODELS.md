# Shared models and words (mobile)

The mobile app speaks the JSON in `docs/BACKEND_API.md` with the **same model names and JSON keys** as the
Dashboard reference (D17: defined first in `Dashboard/`, copied here unchanged at commit `e06960f`; the React
`web/` app uses the generated `web/src/lib/database.types.ts` instead). `Dashboard/` is no longer in the working
tree, so **these files are now the Dart source of truth** — change them together with `BACKEND_API.md`.

## Freezed models — `lib/core/models/` (import `models.dart`)

| File | Models | Source |
|---|---|---|
| `enums.dart` | WorkType, AppRole (+ `wire` / `AppRoleX.parse`), DayStatus (+ `not_yet`, `weekend`), CheckMethod, EventResult, RequestStatus, EmployeeStatus, DeviceStatus, SiteKind, OutOfZonePolicy, TenantStatus, AlertType | §2 enums |
| `org.dart` | TenantBranding, Tenant, Branch, Department, Shift, Site (from `site_list`), Employee, DirectoryEntry, Device, UserRole | tables / views |
| `attendance.dart` | AttendanceEvent, AttendanceLocation, AttendanceDay, Regularization, CheckReceipt (+ ReceiptSite, ReceiptDay) | tables, `attendance_check` |
| `leaves.dart` | LeaveType, LeaveBalance, LeaveRequest, Holiday, LeaveCalendarEntry, LeavePreview (+ LeaveConflict, LeaveTeam, ApprovalStep), BulkDecision | tables, RPCs |
| `dashboard.dart` | TenantToday (+ TodayCounts, BranchCount, OverviewAlert), TrendPoint, PendingApprovals, ImportCheck (+ ImportError), AuditEntry, **AppNotification** | RPCs, `notifications` |
| `mobile.dart` (mobile only) | **TenantPublic** (`tenant_by_code`), **DeviceBinding** (`bind_device`, `needsApproval`), **JwtClaims** (hook claims; `fromAccessToken`, `appRoles`, `hasTenant`, `isManager`), **TeamToday** + **TeamTodayRow** (`team_today`; `counts` is a map keyed by day status → `count(DayStatus)`) | §1 claims, §5 RPCs |

The Dashboard's Super Admin models (`platform.dart`) are not used on mobile.
Models live in `lib/core/models/` rather than `lib/features/*/domain` (as M-08 first planned) so the files stay
identical to the reference copy.

Rules: JSON keys snake_case via `build.yaml` (`field_rename: snake`, `explicit_to_json`, `include_if_null: false`);
unknown enum values fall back (`unknownEnumValue`); dates `YYYY-MM-DD` parse to `DateTime`; numerics are `double`;
generated `*.freezed.dart` / `*.g.dart` are committed (`dart run build_runner build --delete-conflicting-outputs`).
Tests parse real responses in `test/fixtures/` (Dashboard captures + `tenant_by_code`, `team_today`,
`jwt_claims_manager` captured 2026-12-05 from the seeded hosted project) and the BACKEND_API receipt sample.

## Words — `lib/l10n/app_ar.arb` (template) + `app_en.arb`

Shared concepts reuse the Dashboard key names (`common*`, `status*`, `workType*`, `role*`, `leaves*` …) when added;
mobile-only prefixes: `tab*`, `toast*`, plus one prefix per screen (`login*`, `home*`, `verify*` …).
Formatting: `Fmt` in `lib/core/l10n/l10n.dart` — **Western digits** in both languages (D6); `Fmt.westernDigits`
normalises Arabic-Indic input.
