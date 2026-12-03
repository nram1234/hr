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

### Web dashboard (`screens/`)
| File | Screen | Phase |
|---|---|---|
| Sidebar | Navigation component (HR mode + Super Admin mode) | MVP |
| Overview | Today KPIs, branch map, alerts, pending approvals, 14-day trend | MVP |
| Employees | Table, filters, import from Excel, invite | MVP |
| EmployeeProfile | Header, tabs, check-in log with location, projects, balances | MVP |
| LiveAttendance | Geofence map with check-in points + live feed | MVP |
| HRLeaves | Bulk approvals, conflicts, December calendar, holidays | MVP |
| HRProjects | Projects budget, utilization, timesheets to review | Phase 2 |
| HREvaluations | Cycle stepper, distribution, formula, managers' progress | Phase 2/3 |
| Reports | Report catalog + preview + export | MVP (basic) / Phase 3 |
| Settings | Sites & geofences editor, check-in methods, out-of-zone policy (+ tabs for shifts, leave policies, criteria, roles, anti-cheat, audit log) | MVP |
| Tenants | Super Admin: companies, plan, usage, status | MVP (basic) |
| Plans | Super Admin: plans and subscription events | Phase 3 |

Not drawn yet (build from the design system, same patterns): shifts editor, leave-policy editor, roles & permissions, audit log, company onboarding wizard, English/LTR variants.
