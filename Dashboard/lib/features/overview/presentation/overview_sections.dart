import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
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

// D-10 sections (filled in next task)
class AlertsCard extends StatelessWidget {
  const AlertsCard({super.key, required this.alerts});
  final List<OverviewAlert> alerts;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class BranchMapCard extends StatelessWidget {
  const BranchMapCard({super.key, required this.byBranch, required this.fieldVisits});
  final List<BranchCount> byBranch;
  final int fieldVisits;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class TrendCard extends StatelessWidget {
  const TrendCard({super.key, required this.filter});
  final OverviewFilter filter;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class OverviewExportButton extends StatelessWidget {
  const OverviewExportButton({super.key, required this.filter});
  final OverviewFilter filter;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
