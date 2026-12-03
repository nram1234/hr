import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/data/reference_data.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/models/models.dart';
import '../../../../core/supabase/supabase.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/profile_repository.dart';

part 'profile_tabs_more.dart';

String methodLabel(CheckMethod m) => switch (m) {
      CheckMethod.gps => 'GPS',
      CheckMethod.qr => 'QR',
      CheckMethod.wifi => 'Wi-Fi',
      CheckMethod.manual => '✎',
    };

/// Design "attendance" layout: month stats, recent check-ins (place · distance · method · status) + privacy note,
/// projects and leaves & last evaluation on the side.
class OverviewTab extends StatelessWidget {
  const OverviewTab({super.key, required this.profile});
  final EmployeeProfile profile;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = context.lang;
    final s = profile.stats;
    final now = DateTime.now();
    final stats = [
      HrKpiTile(label: l.profileStatDays(Fmt.month(now, lang)), value: Fmt.number(s.daysPresent, lang)),
      HrKpiTile(label: l.profileStatLate, value: '${Fmt.number(s.lateDays, lang)} · ${l.commonMinutesShort(Fmt.number(s.lateMinutes, lang))}'),
      HrKpiTile(label: l.profileStatOvertime, value: Fmt.hm(s.overtimeMinutes, lang)),
      HrKpiTile(label: l.profileStatProjectHours, value: Fmt.number((s.projectMinutes / 60).round(), lang)),
    ];
    return LayoutBuilder(builder: (context, box) {
      final main = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        LayoutBuilder(builder: (context, b) {
          final perRow = b.maxWidth < 560 ? 2 : 4;
          final w = (b.maxWidth - HrSpace.s12 * (perRow - 1)) / perRow;
          return Wrap(spacing: HrSpace.s12, runSpacing: HrSpace.s12, children: [for (final t in stats) SizedBox(width: w, child: t)]);
        }),
        const SizedBox(height: HrSpace.s20),
        CheckinLogCard(rows: profile.log.take(8).toList()),
      ]);
      final side = Column(children: [
        ProjectsCard(projects: profile.projects),
        const SizedBox(height: HrSpace.s20),
        LeavesEvalCard(profile: profile),
      ]);
      if (box.maxWidth < 1000) return Column(children: [main, const SizedBox(height: HrSpace.s20), side]);
      return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(flex: 2, child: main),
        const SizedBox(width: HrSpace.s20),
        Expanded(child: side),
      ]);
    });
  }
}

class CheckinLogCard extends ConsumerWidget {
  const CheckinLogCard({super.key, required this.rows, this.title});
  final List<LogRow> rows;
  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final sites = {for (final s in ref.watch(sitesProvider).value ?? const <Site>[]) s.id: s};
    return HrCard(
      title: title ?? l.profileRecentCheckins,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(Icons.lock_outline, size: 14, color: c.textTertiary),
          const SizedBox(width: 6),
          Expanded(child: Text(l.profilePrivacyNote, style: HrType.caption.copyWith(color: c.textSecondary))),
        ]),
        const SizedBox(height: HrSpace.s12),
        if (rows.isEmpty)
          const HrEmpty()
        else
          HrDataTable(
            minWidth: 720,
            columns: [
              HrColumn(l.profileColDay, size: ColumnSize.L),
              HrColumn(l.profileColIn, size: ColumnSize.S),
              HrColumn(l.profileColOut, size: ColumnSize.S),
              HrColumn(l.profileColPlace, size: ColumnSize.L),
              HrColumn(l.profileColMethod, size: ColumnSize.S),
              HrColumn(l.profileColStatus),
            ],
            rows: [
              for (final r in rows)
                () {
                  final site = sites[r.checkIn?.siteId];
                  final missingOut = r.day.firstIn != null && r.day.lastOut == null && r.day.needsRegularization;
                  final place = site == null
                      ? (r.day.firstIn == null ? '—' : l.profileHome)
                      : '${pickName(lang, site.nameAr, site.nameEn)} · ${l.commonMetersShort(Fmt.number((r.checkIn?.distanceM ?? 0).round(), lang))}';
                  return <Widget>[
                    Text(Fmt.dayDate(r.day.workDate, lang)),
                    Text(Fmt.time(r.day.firstIn, lang)),
                    Text(r.day.lastOut == null ? (r.day.firstIn == null ? '—' : l.profileNoOut) : Fmt.time(r.day.lastOut, lang),
                        style: HrType.bodySmall.copyWith(color: missingOut ? c.delayText : c.textPrimary)),
                    Text(place, overflow: TextOverflow.ellipsis),
                    Text(r.checkIn == null ? '—' : methodLabel(r.checkIn!.method)),
                    missingOut ? HrStatusChip(label: l.statusMissingOut, tone: HrTone.late) : r.day.status.chip(l),
                  ];
                }(),
            ],
          ),
      ]),
    );
  }
}

class ProjectsCard extends StatelessWidget {
  const ProjectsCard({super.key, required this.projects});
  final List<ProjectAssignment> projects;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    String period(ProjectAssignment p) {
      final from = p.joinedOn == null ? '' : Fmt.month(p.joinedOn!, lang);
      return p.leftOn == null ? from : '$from – ${Fmt.month(p.leftOn!, lang)}';
    }

    return HrCard(
      title: l.profileTabProjects,
      child: projects.isEmpty
          ? const HrEmpty()
          : Column(children: [
              for (final p in projects)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: HrSpace.s8),
                  decoration: BoxDecoration(border: Border(top: BorderSide(color: c.border))),
                  child: Row(children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(p.name, style: HrType.label.copyWith(color: c.textPrimary)),
                        Text([p.role, period(p)].whereType<String>().where((s) => s.isNotEmpty).join(' · '), style: HrType.caption.copyWith(color: c.textSecondary)),
                      ]),
                    ),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(l.commonHoursShort(Fmt.number((p.minutes / 60).round(), lang)), style: HrType.label.copyWith(color: c.textPrimary)),
                      Text(p.status == 'completed' ? '' : l.profileProjectOngoing, style: HrType.caption.copyWith(color: c.textSecondary)),
                    ]),
                  ]),
                ),
            ]),
    );
  }
}

class LeavesEvalCard extends ConsumerWidget {
  const LeavesEvalCard({super.key, required this.profile});
  final EmployeeProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final types = {for (final t in ref.watch(leaveTypesProvider).value ?? const <LeaveType>[]) t.id: t};
    final shown = profile.balances.where((b) => types[b.leaveTypeId]?.code == 'annual' || types[b.leaveTypeId]?.code == 'casual');
    final last = profile.evaluations.firstOrNull;
    return HrCard(
      title: l.profileLeavesAndEval,
      child: Column(children: [
        for (final b in shown)
          _kv(c, pickName(lang, types[b.leaveTypeId]!.nameAr, types[b.leaveTypeId]!.nameEn), Fmt.number(b.available.round(), lang)),
        _kv(c, l.profileLastEvaluation, last == null ? '—' : Fmt.number(last.total.round(), lang)),
      ]),
    );
  }

  Widget _kv(HrColors c, String k, String v) => Container(
        padding: const EdgeInsets.symmetric(vertical: HrSpace.s8),
        decoration: BoxDecoration(border: Border(top: BorderSide(color: c.border))),
        child: Row(children: [
          Expanded(child: Text(k, style: HrType.bodySmall.copyWith(color: c.textPrimary))),
          Text(v, style: HrType.bodyStrong.copyWith(color: c.textPrimary)),
        ]),
      );
}

/// Full log for the last 45 days.
class AttendanceTab extends StatelessWidget {
  const AttendanceTab({super.key, required this.profile});
  final EmployeeProfile profile;

  @override
  Widget build(BuildContext context) => CheckinLogCard(rows: profile.log, title: context.l10n.profileTabAttendance);
}

/// Balances (current year) and recent requests.
class LeavesTab extends ConsumerWidget {
  const LeavesTab({super.key, required this.profile});
  final EmployeeProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    final types = {for (final t in ref.watch(leaveTypesProvider).value ?? const <LeaveType>[]) t.id: t};
    String typeName(String id) => types[id] == null ? '—' : pickName(lang, types[id]!.nameAr, types[id]!.nameEn);
    String n(double v) => Fmt.number(v, lang, decimals: v == v.roundToDouble() ? 0 : 1);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      HrCard(
        title: l.leavesTabBalances,
        child: profile.balances.isEmpty
            ? const HrEmpty()
            : HrDataTable(
                minWidth: 640,
                columns: [
                  HrColumn(l.reportsColLeaveType, size: ColumnSize.L),
                  HrColumn(l.leavesBalanceEntitled, numeric: true),
                  HrColumn(l.leavesBalanceCarried, numeric: true),
                  HrColumn(l.leavesBalanceUsed, numeric: true),
                  HrColumn(l.leavesBalancePending, numeric: true),
                  HrColumn(l.leavesBalanceAvailable, numeric: true),
                ],
                rows: [
                  for (final b in profile.balances)
                    [Text(typeName(b.leaveTypeId)), Text(n(b.entitled + b.adjusted)), Text(n(b.carried)), Text(n(b.used)), Text(n(b.pending)), Text(n(b.available))],
                ],
              ),
      ),
      const SizedBox(height: HrSpace.s20),
      HrCard(
        title: l.leavesTabRequests,
        child: profile.requests.isEmpty
            ? const HrEmpty()
            : HrDataTable(
                minWidth: 640,
                columns: [HrColumn(l.leavesColTypeDuration, size: ColumnSize.L), HrColumn(l.leavesColDates, size: ColumnSize.L), HrColumn(l.leavesColPath, size: ColumnSize.L)],
                rows: [
                  for (final r in profile.requests)
                    [
                      Text(l.leavesTypeDays(typeName(r.leaveTypeId), n(r.workingDays))),
                      Text('${Fmt.shortDate(r.startDate, lang)} – ${Fmt.shortDate(r.endDate, lang)}'),
                      r.status.chip(l),
                    ],
                ],
              ),
      ),
    ]);
  }
}
