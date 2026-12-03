# PROMPT — HR SaaS: web dashboard (Flutter Web)

> Open your coding agent **inside `Dashboard/`** and paste everything below the line.
> Build the backend + mobile first (`../hrapp/PROMPT.md`, Part A) — this dashboard uses the same Supabase project.

---

Read `CLAUDE.md` first.

You are a senior Flutter engineer building a **Flutter Web** dashboard for a multi-tenant HR SaaS in this folder (`Dashboard/`, Flutter package `dashboard`, created with the web platform only). Users: **HR**, **company admin**, **executives** (read-only) and the **Super Admin** (SaaS owner) — one app, role-based routes.

## Read first (they are the spec)

1. `CLAUDE.md`, `docs/DECISIONS.md`, `docs/OPEN_QUESTIONS.md` (use the listed defaults, keep them configurable).
2. `docs/ANALYSIS.ar.md` — especially §3 roles, §4.8 reports & dashboard, §4.10 SaaS, §7 web screen list, §8 non-functional.
3. `design/README.md`, `design/tokens.json`, `design/foundations.dc.html`.
4. Every page in `design/screens/*.dc.html` (Sidebar, Overview, Employees, EmployeeProfile, LiveAttendance, HRLeaves, HRProjects, HREvaluations, Reports, Settings, Tenants, Plans). Match layout, hierarchy, copy (final Arabic), chips, tables, cards. Sample data in `renderVals()` → previews/tests only.
5. The backend is already built in `../hrapp/supabase/` — read `../hrapp/supabase/README.md` and `../hrapp/docs/BACKEND_API.md` (tables, RPCs, Edge Functions). Don't create a second backend; if the web needs a new RPC/table, add a migration there and update that doc.

## Setup

- The project already exists (`flutter create`, web only). Replace the counter template in `lib/main.dart`; keep `web/index.html` (already set to `lang="ar" dir="rtl"`) and `web/manifest.json` brand colors.
- `pubspec.yaml` already has `google_fonts` (needed by `lib/core/theme/`, which already exists — don't copy it again).
- **Theme**: `lib/core/theme/` is already here, identical to `../hrapp/lib/core/theme/` (`HrTheme`, `context.hr`, `HrType`, `HrSpace`, `HrRadius`, `AttendanceStatus`; source tokens: `design/tokens.json`). Keep both copies identical when tokens change.
- **Models / l10n**: mirror the mobile app's Freezed models and ARB keys (`../hrapp/lib/…`) so both apps speak the same JSON and wording.
- **Riverpod 3 + Freezed + go_router** (same conventions as `hrapp/`), `supabase_flutter`.
- Web packages: `fl_chart` (charts), `flutter_map` + `latlong2` (maps, OSM — Q13), `two_dimensional_scrollables` or `data_table_2` (large sortable tables with sticky header + horizontal scroll), `excel` (import/export .xlsx), `pdf` + `printing` (PDF export), `file_picker`, `url_launcher`.
- `usePathUrlStrategy()`; every page and tab is deep-linkable (filters in query params).
- Bundle Readex Pro locally (assets) and set `GoogleFonts.config.allowRuntimeFetching = false` to avoid a flash of fallback font on web.
- Env with `--dart-define-from-file` (SUPABASE_URL, SUPABASE_ANON_KEY). Never the service key.

## Architecture

```
Dashboard/lib/
├── main.dart
├── app/            # router (auth guard, role guard, tenant guard), AppShell (Sidebar + top bar + content)
├── core/theme/     # exists — identical to ../hrapp/lib/core/theme
├── core/widgets/   # HrSidebar, HrPageHeader, HrKpiTile, HrDataTable, HrFilterBar, HrStatusChip, HrMapCard, HrEmpty/Error/Skeleton, HrConfirmDialog
└── features/
    ├── auth/           # login (company code + email + password), forgot password, invite acceptance
    ├── overview/       # لوحة اليوم
    ├── employees/      # list, profile (tabs), create/edit, import from Excel, invite, device reset
    ├── attendance/     # live board + map (Realtime), monthly log, regularizations, exceptions
    ├── leaves/         # requests + bulk approve, balances, policies editor, holidays, team calendar
    ├── projects/       # projects, members/allocation, timesheet review, utilization (Phase 2)
    ├── evaluations/    # cycles, criteria & weights, calibration, publish (Phase 2/3)
    ├── reports/        # catalog, filters, preview, export
    ├── settings/       # sites & geofences, shifts, leave policies, evaluation criteria, roles & permissions, anti-cheat, audit log, company profile/branding
    └── super_admin/    # tenants, plans & subscriptions, usage, support (Phase 3 for billing)
```

## Layout & responsiveness

- RTL default: the **Sidebar sits on the right** (start side) at 264 px; content max width 1440, padding 28/32.
- ≥ 1200 px: full sidebar. 800–1199: collapsed icon rail. < 800: drawer + stacked cards; wide tables scroll horizontally inside their card; toolbars wrap.
- Every page: header (title + subtitle + actions), filters bar, content; loading skeletons, empty states, error with retry, permission-denied state.
- Keyboard and screen-reader friendly: real buttons/links semantics, focus rings, table headers, chart summaries in text.

## Pages (build to the designs)

- **Overview**: 7 KPI tiles (present, late, remote, field, leave, absent, not yet) with dot + label; branch map with counts; alerts (mock-location attempts, repeated absence, device-change requests); "مستني موافقتك" counters linking to queues; 14-working-day on-time vs late chart; filters (branch, department) + Excel export.
- **Employees**: searchable/sortable table (employee, department, manager, type, shift, today status, device), type segmented filter, department/branch filters, pagination, **Import from Excel** (template download → upload → validation preview with row errors → commit via `employees-import` → invites), invite by email, add/edit form (incl. work type, hybrid schedule, shift, manager, sites).
- **EmployeeProfile**: header with live status, tabs (overview, attendance, leaves, projects, evaluations, audit), check-in log with place · distance · method · status and the privacy note, projects list, balances, last evaluation; actions: edit, reset device binding (audited).
- **LiveAttendance**: map with geofence circle(s) and today's check-in points colored by result (Supabase Realtime), legend, live feed (late, out of zone pending approval, late upload/offline, mock rejected), tabs: live / monthly log / regularizations; exceptions approve/reject.
- **HRLeaves**: requests table with multi-select bulk approve/reject (only items already approved by the manager when the type needs HR), conflict notes, month calendar heatmap of people on leave, public holidays list; tabs for balances (adjustments audited) and policies (leave types: accrual, carry-over, expiry, attachments, approval path).
- **HRProjects** (Phase 2): KPIs, active projects table with hours budget bars and status (on track / at risk / over), utilization by department, timesheets to review.
- **HREvaluations** (Phase 2/3): cycle stepper (open → self → manager → calibration → publish), score distribution, editable formula/weights (default 40/25/20/15), managers' progress with reminders, calibration view, publish + PIP/development plans; annual + 360° in Phase 3.
- **Reports**: catalog (monthly attendance, lateness & absence, overtime, leave balances, project hours, evaluation distribution, turnover), filters (period, department, team, employee type), preview chart + table, export **Excel** and **PDF** (Arabic shaping + RTL in PDF).
- **Settings**: Sites & geofences editor (list + map, drag center, radius slider 50–300 m, coordinates, allowed methods GPS/QR/Wi-Fi, out-of-zone policy reject vs exception, GPS accuracy limit), Shifts (incl. night shifts crossing midnight, grace, breaks, work days), Leave policies, Evaluation criteria, Roles & permissions, Anti-cheat (mock-location policy, GPS accuracy limit, device binding, offline window), Audit log (filterable, read-only), Company profile (name, logo, language, timezone, weekend days).
- **Super Admin** (`/sa/*`, Sidebar mode `sa`): Tenants (KPIs, table with plan, seats used bar, status trial/active/past due/suspended, renewal), tenant detail (usage, support-access grants — never raw employee data without a grant), Plans & subscription events (prices are `[PRICE]` until Q2; payment provider behind an interface — Q10). Company onboarding wizard: create tenant → admin invite → sites & shifts → import employees.

## Security

- Route guards by role; **RLS is the real guard** — never rely on hiding UI. Super Admin screens call only platform RPCs.
- All destructive or sensitive actions confirm first and are audited server-side.
- Session timeout + refresh; sign-out clears caches.

## Quality bar

- `flutter analyze` clean; unit tests for providers (filters, bulk approve, import validation), widget tests for Overview, Employees table, Settings geofence editor, in **ar/en** and **light/dark**.
- Performance: paginate server-side (25/50/100), debounce search, lazy-load tabs, Realtime subscriptions scoped to tenant + today and disposed on leave. Build with `flutter build web --release` (try `--wasm`, keep CanvasKit fallback) and report bundle size.
- Deployment notes in `README.md` (hosting per Q14, SPA rewrites to `index.html`, cache headers).

## Phases (stop after each for review)

1. **MVP**: auth, shell + sidebar, Overview, Employees (list, profile, create, import, invite), LiveAttendance + regularizations/exceptions, HRLeaves (requests, balances, holidays), Settings (sites/geofences, shifts, leave policies, roles), basic Reports (monthly attendance, lateness/absence, leave balances) with Excel export, Super Admin tenants (basic).
2. **Phase 2**: Projects & timesheets, monthly evaluation cycle, more reports, PDF export, audit log UI.
3. **Phase 3**: annual evaluation + 360°, plans & billing, payroll export, onboarding wizard polish.

After each phase list what was built, deviations from the designs, and new open questions (append to `docs/OPEN_QUESTIONS.md`).
