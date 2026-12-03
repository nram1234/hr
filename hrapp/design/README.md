# Design

- **Live canvas** (all screens, comments, clickable prototype): https://claude.ai/artifact/2U5QfaoQWjGgVRhnErx9PL
- **Figma** (variables `Color`, `Color Dark`, `Layout`, text styles): https://www.figma.com/design/lA2JshduqTYfuhyDzxHtZU
- **Tokens**: `tokens.json` (source of truth) → Dart in `lib/core/theme/`.

## How to read a `.dc.html` screen

Each file is one screen. The markup inside `<x-dc>` is the layout; inline styles hold sizes, gaps, radii; the copy is the real Arabic text to ship. Data shown in lists comes from the `renderVals()` script at the bottom (sample data only). Colors are CSS variables:

| CSS var | Token | | CSS var | Token |
|---|---|---|---|---|
| `--bg` | bg/app | | `--ok` / `--okb` / `--okt` | status/present (+bg, +text) |
| `--sf` | bg/surface | | `--lt` / `--ltb` / `--ltt` | status/late |
| `--sk` | bg/sunken | | `--ab` / `--abb` / `--abt` | status/absent |
| `--br` | brand/primary | | `--lv` / `--lvb` / `--lvt` | status/leave |
| `--brp` | brand/primary-pressed | | `--rm` / `--rmb` / `--rmt` | status/remote |
| `--tint` | brand/tint | | `--fd` / `--fdb` / `--fdt` | status/field |
| `--onb` | brand/on-primary | | `--hd` / `--hdb` / `--hdt` | status/holiday |
| `--ac` | brand/accent | | `--bd` / `--bd2` | border/default, border/strong |
| `--tx` / `--tx2` / `--tx3` | text/primary, secondary, tertiary | | `.dark` class | dark palette |

## Screen index (`screens/`)


### Mobile — employee (`screens/`)
| File | Screen | Phase |
|---|---|---|
| Login | Company code + email/phone + password, language switch, device-binding note | MVP |
| LocationConsent | Pre-permission explainer (when / what / who sees it) before the OS prompt | MVP |
| Home | 3 states (Tweaks): inside zone, outside zone (disabled + exception request), working (timer + check-out) | MVP |
| Verify | Location map + server checks (device, server time, geofence, mock) — no selfie | MVP |
| CheckInSuccess | Receipt: server time, site, distance, method, status | MVP |
| Attendance | Month calendar with status dots, summary, missing check-out → regularization | MVP |
| Leaves | Balances, my requests with status | MVP |
| LeaveRequest | Type, dates, working-days calc, balance after, team conflict warning, approval path | MVP |
| Projects | Running timer, weekly timesheet bars, my projects with budget use | Phase 2 |
| DailyReport | Availability status, today's plan checklist, done, blockers | Phase 2 |
| Evaluations | Monthly score breakdown (formula), 6-month trend, manager note | Phase 2 |
| Notifications | Grouped list, unread state | MVP |
| Profile | Work type, shift, my evaluations, my location data, bound device, language, dark mode, logout | MVP |
| TabBar | Bottom navigation component (5 tabs) | MVP |
| States | Loading skeleton, empty state, offline queue + error toast | MVP |
| DarkMode | Dark versions of Home / Attendance / Leaves | MVP |

### Mobile — manager
| File | Screen | Phase |
|---|---|---|
| Approvals | Leaves, regularizations, out-of-zone exceptions with approve/reject | MVP |
| TeamToday | Team status today with counts | MVP |
| FieldMap | Last check-in per field employee (not live tracking) + today's visits | Phase 2 |
| TeamEvaluation | Auto scores + manager ratings + notes | Phase 2 |


## Suggested routes (go_router)


| Screen file | Route |
|---|---|
| Login | `/login` |
| LocationConsent | `/onboarding/location` |
| Home | `/` (tab: home) |
| Verify | `/check/verify?type=in|out` |
| CheckInSuccess | `/check/done/:id` |
| Attendance | `/attendance` (tab) |
| Leaves | `/leaves` (tab) |
| LeaveRequest | `/leaves/new` |
| Projects | `/projects` (tab) |
| DailyReport | `/daily-report` |
| Evaluations | `/profile/evaluations` |
| Notifications | `/notifications` |
| Profile | `/profile` (tab) |
| Approvals | `/manager/approvals` |
| TeamToday | `/manager/team` |
| FieldMap | `/manager/field` |
| TeamEvaluation | `/manager/evaluations/:employeeId` |
