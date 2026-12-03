# Shared models and words

Both apps speak the same JSON (`hrapp/docs/BACKEND_API.md`) with the **same model names and JSON keys**.
Owner priority (D17): defined first in `Dashboard/`, mirrored to `hrapp/` in M-03 / M-08 — copy the files, don't rename.

## Freezed models — `lib/core/models/`

| File | Models | Source |
|---|---|---|
| `enums.dart` | WorkType, AppRole (+ `wire`/`parse`), DayStatus (+ `not_yet`), CheckMethod, EventResult, RequestStatus, EmployeeStatus, DeviceStatus, SiteKind, OutOfZonePolicy, TenantStatus, AlertType | §2 enums |
| `org.dart` | TenantBranding, Tenant, Branch, Department, Shift, Site (from `site_list`), Employee, DirectoryEntry, Device, UserRole | tables / views |
| `attendance.dart` | AttendanceEvent, AttendanceLocation, AttendanceDay, Regularization, CheckReceipt (+ ReceiptSite, ReceiptDay) | tables, `attendance_check` |
| `leaves.dart` | LeaveType, LeaveBalance, LeaveRequest, Holiday, LeaveCalendarEntry, LeavePreview (+ LeaveConflict, LeaveTeam, ApprovalStep), BulkDecision | tables, RPCs |
| `dashboard.dart` | TenantToday (+ TodayCounts, BranchCount, OverviewAlert), TrendPoint, PendingApprovals, ImportCheck (+ ImportError), AuditEntry, AppNotification | RPCs |
| `platform.dart` | Plan, SaTenantList (+ SaKpis, SaTenantRow), SaTenantDetail (+ UsagePoint, SupportGrant, SaTenantCounts) | `sa_*` RPCs |

Rules: JSON keys snake_case via `build.yaml` (`field_rename: snake`); unknown enum values fall back (`unknownEnumValue`);
dates `YYYY-MM-DD` parse to `DateTime`; numerics are `double`; generated files `*.freezed.dart`, `*.g.dart` are committed.
Tests parse real API responses in `test/fixtures/`.

## Words — `lib/l10n/app_ar.arb` (template) + `app_en.arb`

Key prefixes: `common*`, `nav*`, `role*`, `status*`, `workType*`, `auth*`, `overview*`, `employees*`, `import*`,
`profile*`, `attendance*`, `leaves*`, `settings*`, `dow*` (0 = Sunday), `reports*`, `sa*`. The mobile app reuses the same keys
for shared concepts (statuses, work types, roles, leave words) and adds its own prefixes for mobile-only screens.
Formatting: `Fmt` in `lib/core/l10n/l10n.dart` (Arabic-Indic digits in Arabic UI).
