import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/export/xlsx.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/overview_repository.dart';

/// 7 KPI tiles: present, late, remote, field, leave, absent, not yet (dot + label, never colour alone).
class KpiGrid extends StatelessWidget {
  const KpiGrid({super.key, required this.today});
  final TenantToday today;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = context.lang;
    final c = context.hr;
    final k = today.counts;
    String n(int v) => Fmt.number(v, lang);
    final tiles = [
      HrKpiTile(label: l.statusPresent, value: n(k.present), hint: l.overviewOfEmployees(n(today.total)), dot: c.present),
      HrKpiTile(label: l.statusLate, value: n(k.late), hint: l.overviewAvgLate(n(today.avgLateMinutes)), dot: c.delay),
      HrKpiTile(label: l.statusRemote, value: n(k.remote), hint: l.overviewRemoteWithPlan(n(today.remoteWithPlan)), dot: c.remote),
      HrKpiTile(label: l.statusField, value: n(k.field), hint: l.overviewFieldVisits(n(today.fieldVisitsOpen)), dot: c.field),
      HrKpiTile(label: l.statusLeave, value: n(k.leave), hint: l.overviewSickLeave(n(today.leaveSick)), dot: c.leave),
      HrKpiTile(label: l.statusAbsent, value: n(k.absent), hint: l.overviewAbsentNoPermission, dot: c.absent),
      HrKpiTile(label: l.statusNotYet, value: n(k.notYet), hint: l.overviewNotYetHint, dot: c.holiday),
    ];
    return LayoutBuilder(builder: (context, box) {
      const gap = HrSpace.s12;
      final perRow = (box.maxWidth / 152).floor().clamp(2, 7);
      final w = (box.maxWidth - gap * (perRow - 1)) / perRow;
      return Wrap(spacing: gap, runSpacing: gap, children: [for (final t in tiles) SizedBox(width: w, child: t)]);
    });
  }
}

/// "مستني موافقتك" — counters linking to the queues.
class PendingCard extends StatelessWidget {
  const PendingCard({super.key, required this.pending});
  final PendingApprovals pending;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final rows = <(String, int, String)>[
      (l.overviewPendingLeaves, pending.leaves, Routes.leaves),
      (l.overviewPendingRegularizations, pending.regularizations, '${Routes.attendance}?tab=regularizations'),
      (l.overviewPendingExceptions, pending.exceptions, '${Routes.attendance}?tab=exceptions'),
      (l.overviewPendingTimesheets, pending.timesheets, Routes.projects),
      if (pending.devices != null) (l.overviewPendingDevices, pending.devices!, '${Routes.employees}?device=pending'),
    ];
    return HrCard(
      title: l.overviewPending,
      trailing: TextButton(onPressed: () => context.go(Routes.leaves), child: Text(l.commonAll)),
      child: Column(
        children: [
          for (final (label, count, route) in rows)
            InkWell(
              onTap: () => context.go(route),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: HrSpace.s8),
                decoration: BoxDecoration(border: Border(top: BorderSide(color: c.border))),
                child: Row(children: [
                  Expanded(child: Text(label, style: HrType.bodySmall.copyWith(color: c.textPrimary))),
                  Text(Fmt.number(count, lang), style: HrType.bodySmall.copyWith(color: c.textSecondary)),
                ]),
              ),
            ),
        ],
      ),
    );
  }
}

/// Alerts: mock-location attempts, repeated absence, device change requests.
class AlertsCard extends StatelessWidget {
  const AlertsCard({super.key, required this.alerts});
  final List<OverviewAlert> alerts;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    return HrCard(
      title: l.overviewAlerts,
      trailing: Text(l.overviewAlertsNew(Fmt.number(alerts.length, lang)), style: HrType.caption.copyWith(color: c.textSecondary)),
      child: alerts.isEmpty
          ? HrEmpty(message: l.overviewNoAlerts, icon: Icons.verified_outlined)
          : Column(
              children: [
                for (final a in alerts.take(6)) ...[
                  _AlertRow(alert: a),
                  const SizedBox(height: HrSpace.s8),
                ],
              ],
            ),
    );
  }
}

class _AlertRow extends StatelessWidget {
  const _AlertRow({required this.alert});
  final OverviewAlert alert;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final name = pickName(lang, alert.fullNameAr, alert.fullNameEn);
    final (title, body, bg, fg, dot) = switch (alert.type) {
      AlertType.mockLocation => (l.overviewAlertMock, l.overviewAlertMockBody(name, Fmt.time(alert.at, lang)), c.absentBg, c.absentText, c.absent),
      AlertType.repeatedAbsence => (l.overviewAlertAbsence, l.overviewAlertAbsenceBody(name, Fmt.number(alert.count ?? 0, lang)), c.delayBg, c.delayText, c.delay),
      AlertType.deviceChange => (l.overviewAlertDevice, l.overviewAlertDeviceBody(name), c.bgApp, c.textPrimary, c.primary),
    };
    return InkWell(
      borderRadius: BorderRadius.circular(HrRadius.webControl),
      onTap: () => context.go(Routes.employee(alert.employeeId)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: HrSpace.s12, vertical: 10),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(HrRadius.webControl)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(padding: const EdgeInsets.only(top: 7), child: HrDot(color: dot)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: HrType.label.copyWith(color: fg)),
              Text(body, style: HrType.caption.copyWith(color: c.textSecondary)),
            ]),
          ),
        ]),
      ),
    );
  }
}

/// Branch map with the number of people on site per branch (check-in places only — no tracking).
class BranchMapCard extends ConsumerWidget {
  const BranchMapCard({super.key, required this.byBranch, required this.fieldVisits});
  final List<BranchCount> byBranch;
  final int fieldVisits;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    final siteByBranch = {for (final s in sites.where((s) => s.kind == SiteKind.branch && s.branchId != null)) s.branchId!: s};
    final placed = [
      for (final b in byBranch)
        if (siteByBranch[b.branchId] case final site?) (b, LatLng(site.lat, site.lng)),
    ];
    final center = placed.isEmpty
        ? const LatLng(30.0444, 31.2357)
        : LatLng(placed.map((p) => p.$2.latitude).reduce((a, b) => a + b) / placed.length,
            placed.map((p) => p.$2.longitude).reduce((a, b) => a + b) / placed.length);
    return HrCard(
      title: l.overviewBranchMap,
      trailing: TextButton(onPressed: () => context.go(Routes.attendance), child: Text(l.overviewOpenFullMap)),
      child: SizedBox(
        height: 300,
        child: HrMap(
          center: center,
          zoom: 14,
          fit: [for (final p in placed) p.$2],
          semanticLabel: '${l.overviewBranchMapA11y}: ${byBranch.map((b) => '${pickName(lang, b.nameAr, b.nameEn)} ${b.onSite}').join('، ')}',
          labels: [
            for (final (b, at) in placed)
              Marker(
                point: at,
                width: 150,
                height: 82,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: c.primary.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                      border: Border.all(color: c.primary, width: 2),
                    ),
                    child: Text(Fmt.number(b.onSite, lang), style: HrType.bodyStrong.copyWith(color: c.primary)),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(color: c.bgSurface, borderRadius: BorderRadius.circular(HrRadius.full), border: Border.all(color: c.border)),
                    child: Text(pickName(lang, b.nameAr, b.nameEn), style: HrType.caption.copyWith(color: c.textPrimary), overflow: TextOverflow.ellipsis),
                  ),
                ]),
              ),
          ],
        ),
      ),
    );
  }
}

/// On time vs late for the last 14 working days (+ text summary for screen readers).
class TrendCard extends ConsumerWidget {
  const TrendCard({super.key, required this.filter});
  final OverviewFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final trend = ref.watch(tenantTrendProvider(filter));
    return HrCard(
      title: l.overviewTrend,
      trailing: Wrap(spacing: HrSpace.s12, children: [
        _Legend(color: c.primary, label: l.statusOnTime),
        _Legend(color: c.delay, label: l.statusLate),
      ]),
      child: HrAsync(
        value: trend,
        onRetry: () => ref.invalidate(tenantTrendProvider(filter)),
        data: (points) {
          if (points.isEmpty) return const HrEmpty();
          final avgOn = points.map((p) => p.onTime).reduce((a, b) => a + b) / points.length;
          final avgLate = points.map((p) => p.late).reduce((a, b) => a + b) / points.length;
          final maxY = points.map((p) => p.onTime + p.late).reduce((a, b) => a > b ? a : b).toDouble();
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Semantics(
              label: l.overviewTrendSummary(Fmt.number(points.length, lang), Fmt.number(avgOn.round(), lang), Fmt.number(avgLate.round(), lang)),
              child: ExcludeSemantics(
                child: SizedBox(
                  height: 170,
                  child: BarChart(BarChartData(
                    maxY: maxY == 0 ? 1 : maxY * 1.1,
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(),
                      rightTitles: const AxisTitles(),
                      topTitles: const AxisTitles(),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (v, meta) => SideTitleWidget(
                            meta: meta,
                            child: Text(Fmt.number(points[v.toInt()].date.day, lang), style: HrType.overline.copyWith(color: c.textSecondary)),
                          ),
                        ),
                      ),
                    ),
                    barTouchData: const BarTouchData(enabled: true),
                    barGroups: [
                      for (var i = 0; i < points.length; i++)
                        BarChartGroupData(x: i, barRods: [
                          BarChartRodData(
                            toY: (points[i].onTime + points[i].late).toDouble(),
                            width: 22,
                            borderRadius: BorderRadius.circular(6),
                            rodStackItems: [
                              BarChartRodStackItem(0, points[i].onTime.toDouble(), c.primary),
                              BarChartRodStackItem(points[i].onTime.toDouble(), (points[i].onTime + points[i].late).toDouble(), c.delay),
                            ],
                          ),
                        ]),
                    ],
                  )),
                ),
              ),
            ),
          ]);
        },
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 6),
        Text(label, style: HrType.caption.copyWith(color: context.hr.textSecondary)),
      ]);
}

/// Excel export of today's counters, branches and the 14-day trend.
class OverviewExportButton extends ConsumerWidget {
  const OverviewExportButton({super.key, required this.filter});
  final OverviewFilter filter;

  static Map<String, List<List<Object?>>> sheets(AppLocalizations l, String lang, TenantToday t, List<TrendPoint> trend) => {
        l.overviewTitle: [
          [l.employeesColToday, Fmt.dateIso(t.date)],
          [l.statusPresent, t.counts.present],
          [l.statusLate, t.counts.late],
          [l.statusRemote, t.counts.remote],
          [l.statusField, t.counts.field],
          [l.statusLeave, t.counts.leave],
          [l.statusAbsent, t.counts.absent],
          [l.statusNotYet, t.counts.notYet],
        ],
        l.employeesColBranch: [
          [l.employeesColBranch, l.statusPresent, l.saColEmployees],
          for (final b in t.byBranch) [pickName(lang, b.nameAr, b.nameEn), b.onSite, b.total],
        ],
        l.overviewTrend: [
          [l.leavesHolidayDate, l.statusOnTime, l.statusLate],
          for (final p in trend) [Fmt.dateIso(p.date), p.onTime, p.late],
        ],
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    return HrPrimaryButton(
      label: l.commonExportExcel,
      icon: Icons.download_outlined,
      onPressed: () async {
        final t = await ref.read(tenantTodayProvider(filter).future);
        final trend = await ref.read(tenantTrendProvider(filter).future);
        buildXlsx(sheets(l, lang, t, trend), rtl: lang == 'ar', downloadName: 'overview-${Fmt.dateIso(t.date)}.xlsx');
      },
    );
  }
}
