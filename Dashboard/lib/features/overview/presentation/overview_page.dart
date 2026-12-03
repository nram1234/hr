import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/overview_repository.dart';
import 'overview_sections.dart';

/// لوحة اليوم — Overview (design: Overview.dc.html). Filters live in the URL (?branch=&dept=).
class OverviewPage extends ConsumerWidget {
  const OverviewPage({super.key, this.branchId, this.departmentId});
  final String? branchId;
  final String? departmentId;

  void _setFilter(BuildContext context, {String? branch, String? dept}) {
    final q = <String, String>{'branch': ?branch, 'dept': ?dept};
    context.go(Uri(path: Routes.overview, queryParameters: q.isEmpty ? null : q).toString());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    final filter = (branchId: branchId, departmentId: departmentId);
    final today = ref.watch(tenantTodayProvider(filter));
    final branches = ref.watch(branchesProvider).value ?? const <Branch>[];
    final departments = ref.watch(departmentsProvider).value ?? const <Department>[];
    final now = DateTime.now();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HrPageHeader(
          title: l.overviewTitle,
          subtitle: '${Fmt.longDate(today.value?.date ?? now, lang)} · ${l.commonLastUpdated(Fmt.time(now, lang))}',
          actions: [
            HrSearchField(
              hint: l.overviewSearchEmployee,
              width: 220,
              onChanged: (q) {
                if (q.isNotEmpty) context.go(Uri(path: Routes.employees, queryParameters: {'q': q}).toString());
              },
            ),
            HrFilterDropdown<String>(
              allLabel: l.commonAllBranches,
              items: [for (final b in branches) (b.id, pickName(lang, b.nameAr, b.nameEn))],
              value: branchId,
              onChanged: (v) => _setFilter(context, branch: v, dept: departmentId),
            ),
            HrFilterDropdown<String>(
              allLabel: l.commonAllDepartments,
              items: [for (final d in departments) (d.id, pickName(lang, d.nameAr, d.nameEn))],
              value: departmentId,
              onChanged: (v) => _setFilter(context, branch: branchId, dept: v),
            ),
            OverviewExportButton(filter: filter),
          ],
        ),
        const SizedBox(height: HrSpace.s20),
        HrAsync(
          value: today,
          onRetry: () => ref.invalidate(tenantTodayProvider(filter)),
          loading: const HrCard(child: HrSkeleton(lines: 4)),
          data: (t) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              KpiGrid(today: t),
              const SizedBox(height: HrSpace.s20),
              LayoutBuilder(builder: (context, box) {
                final side = Column(children: [
                  AlertsCard(alerts: t.alerts),
                  const SizedBox(height: HrSpace.s20),
                  PendingCard(pending: t.pending),
                ]);
                final map = BranchMapCard(byBranch: t.byBranch, fieldVisits: t.counts.field);
                if (box.maxWidth < 900) {
                  return Column(children: [map, const SizedBox(height: HrSpace.s20), side]);
                }
                return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(flex: 2, child: map),
                  const SizedBox(width: HrSpace.s20),
                  Expanded(child: side),
                ]);
              }),
              const SizedBox(height: HrSpace.s20),
              TrendCard(filter: filter),
            ],
          ),
        ),
      ],
    );
  }
}
