import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/presentation/session_provider.dart';
import '../data/leaves_repository.dart';
import 'leaves_side.dart';

/// الإجازات — HRLeaves (design: HRLeaves.dc.html). ?tab=requests|balances|holidays|policies
class LeavesPage extends ConsumerWidget {
  const LeavesPage({super.key, this.tab = 'requests'});
  final String tab;

  static const tabs = ['requests', 'balances', 'holidays', 'policies'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    final queue = ref.watch(leaveQueueProvider).value;
    final index = tabs.indexOf(tab).clamp(0, tabs.length - 1);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      HrPageHeader(
        title: l.leavesTitle,
        subtitle: queue == null ? null : l.leavesSubtitle(Fmt.number(queue.requests.length, lang), Fmt.number(queue.onLeaveToday, lang)),
      ),
      const SizedBox(height: HrSpace.s16),
      HrTabs(
        labels: [l.leavesTabRequests, l.leavesTabBalances, l.leavesTabHolidays, l.leavesTabPolicies],
        index: index,
        onChanged: (i) {
          if (tabs[i] == 'policies') {
            context.go('${Routes.settings}?tab=leave_policies');
            return;
          }
          context.go(Uri(path: Routes.leaves, queryParameters: i == 0 ? null : {'tab': tabs[i]}).toString());
        },
      ),
      const SizedBox(height: HrSpace.s20),
      switch (tabs[index]) {
        'balances' => const BalancesTab(),
        'holidays' => const HolidaysTab(),
        _ => LayoutBuilder(builder: (context, box) {
            const requests = RequestsCard();
            const side = Column(children: [LeaveCalendarCard(), SizedBox(height: HrSpace.s20), UpcomingHolidaysCard()]);
            if (box.maxWidth < 1100) return const Column(children: [requests, SizedBox(height: HrSpace.s20), side]);
            return const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(flex: 2, child: requests),
              SizedBox(width: HrSpace.s20),
              Expanded(child: side),
            ]);
          }),
      },
    ]);
  }
}

class RequestsCard extends ConsumerStatefulWidget {
  const RequestsCard({super.key});
  @override
  ConsumerState<RequestsCard> createState() => _RequestsCardState();
}

class _RequestsCardState extends ConsumerState<RequestsCard> {
  final _selected = <String>{};
  bool _busy = false;

  Future<void> _bulk(bool approve) async {
    final l = context.l10n;
    final lang = context.lang;
    final note = await showHrConfirm(
      context,
      title: approve ? l.leavesApproveSelected : l.leavesRejectSelected,
      body: l.leavesSelected(Fmt.number(_selected.length, lang)),
      confirmLabel: approve ? l.commonApprove : l.commonReject,
      destructive: !approve,
      withNote: true,
      noteRequired: !approve,
      noteLabel: approve ? l.commonNote : l.commonReason,
    );
    if (note == null) return;
    setState(() => _busy = true);
    try {
      final r = await ref.read(leaveActionsProvider).bulk(_selected.toList(), approve: approve, note: note.isEmpty ? null : note);
      _selected.clear();
      if (mounted) showHrSnack(context, l.leavesBulkDone(Fmt.number(r.decided.length, lang), Fmt.number(r.skipped.length, lang)));
    } catch (_) {
      if (mounted) showHrSnack(context, l.commonErrorBody, error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final queue = ref.watch(leaveQueueProvider);
    final people = ref.watch(directoryByIdProvider);
    final depts = {for (final d in ref.watch(departmentsProvider).value ?? const <Department>[]) d.id: d};
    final types = {for (final t in ref.watch(leaveTypesProvider).value ?? const <LeaveType>[]) t.id: t};
    final readOnly = ref.watch(sessionProvider)?.readOnly ?? true;
    String num1(double v) => Fmt.number(v, lang, decimals: v == v.roundToDouble() ? 0 : 1);

    return HrCard(
      child: HrAsync(
        value: queue,
        onRetry: () => ref.invalidate(leaveQueueProvider),
        data: (q) {
          final selectable = {for (final r in q.requests) if (r.status == RequestStatus.pendingHr) r.id};
          _selected.removeWhere((id) => !selectable.contains(id));
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (!readOnly)
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: HrSpace.s8,
                children: [
                  Text.rich(TextSpan(children: [
                    TextSpan(text: l.leavesSelected(Fmt.number(_selected.length, lang)), style: HrType.label.copyWith(color: c.textPrimary)),
                    TextSpan(text: ' ${l.leavesSelectedHint}', style: HrType.caption.copyWith(color: c.textSecondary)),
                  ])),
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    HrControlButton(label: l.commonReject, onPressed: _selected.isEmpty || _busy ? null : () => _bulk(false)),
                    const SizedBox(width: HrSpace.s8),
                    HrPrimaryButton(label: l.leavesApproveSelected, busy: _busy, onPressed: _selected.isEmpty ? null : () => _bulk(true)),
                  ]),
                ],
              ),
            const SizedBox(height: HrSpace.s12),
            if (q.requests.isEmpty)
              HrEmpty(message: l.leavesNoRequests, icon: Icons.task_alt)
            else
              HrDataTable(
                minWidth: 980,
                selected: readOnly ? null : [for (final r in q.requests) _selected.contains(r.id)],
                onSelect: (i, v) {
                  final id = q.requests[i].id;
                  if (!selectable.contains(id)) return;
                  setState(() => v ? _selected.add(id) : _selected.remove(id));
                },
                columns: [
                  HrColumn(l.leavesColEmployee, size: ColumnSize.L),
                  HrColumn(l.leavesColTypeDuration),
                  HrColumn(l.leavesColDates),
                  HrColumn(l.leavesColBalance, size: ColumnSize.S),
                  HrColumn(l.leavesColPath, size: ColumnSize.L),
                  HrColumn(l.leavesColNotes, size: ColumnSize.L),
                ],
                rows: [
                  for (final r in q.requests)
                    () {
                      final emp = people[r.employeeId];
                      final type = types[r.leaveTypeId];
                      final bal = q.balanceFor(r);
                      final conflicts = conflictsFor(r, emp?.departmentId, q.calendar);
                      final note = [
                        for (final cf in conflicts.take(2))
                          l.leavesConflictWith(people[cf.employeeId]?.name(lang) ?? '—', Fmt.shortDate(cf.startDate.isBefore(r.startDate) ? r.startDate : cf.startDate, lang)),
                        if (r.reason != null && conflicts.isEmpty) r.reason!,
                      ].join(' · ');
                      return <Widget>[
                        Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(emp?.name(lang) ?? '—', style: HrType.label.copyWith(color: c.textPrimary)),
                          Text(depts[emp?.departmentId] == null ? '' : pickName(lang, depts[emp!.departmentId]!.nameAr, depts[emp.departmentId]!.nameEn),
                              style: HrType.caption.copyWith(color: c.textSecondary)),
                        ]),
                        Text(l.leavesTypeDays(type == null ? '—' : pickName(lang, type.nameAr, type.nameEn), num1(r.workingDays))),
                        Text(r.startDate == r.endDate ? Fmt.shortDate(r.startDate, lang) : '${Fmt.shortDate(r.startDate, lang)} – ${Fmt.shortDate(r.endDate, lang)}'),
                        Text(bal == null ? '—' : '${num1(bal.available + r.workingDays)} ← ${num1(bal.available)}'),
                        r.status.chip(l),
                        Text(note, style: HrType.caption.copyWith(color: conflicts.isEmpty ? c.textSecondary : c.delayText), maxLines: 2, overflow: TextOverflow.ellipsis),
                      ];
                    }(),
                ],
              ),
          ]);
        },
      ),
    );
  }
}
