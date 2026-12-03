import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/presentation/session_provider.dart';
import '../data/attendance_admin.dart';

/// Month switcher "‹ ديسمبر ٢٠٢٦ ›".
class MonthSwitcher extends StatelessWidget {
  const MonthSwitcher({super.key, required this.month, required this.onChanged});
  final DateTime month;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      IconButton(tooltip: l.commonBack, icon: Icon(rtl ? Icons.chevron_right : Icons.chevron_left), onPressed: () => onChanged(DateTime(month.year, month.month - 1))),
      Text(Fmt.monthYear(month, context.lang), style: HrType.bodyStrong.copyWith(color: context.hr.textPrimary)),
      IconButton(tooltip: l.commonNext, icon: Icon(rtl ? Icons.chevron_left : Icons.chevron_right), onPressed: () => onChanged(DateTime(month.year, month.month + 1))),
    ]);
  }
}

class MonthlyLogTab extends ConsumerStatefulWidget {
  const MonthlyLogTab({super.key});
  @override
  ConsumerState<MonthlyLogTab> createState() => _MonthlyLogTabState();
}

class _MonthlyLogTabState extends ConsumerState<MonthlyLogTab> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = context.lang;
    final data = ref.watch(monthlySummaryProvider(_month));
    final people = ref.watch(directoryByIdProvider);
    String n(int v) => Fmt.number(v, lang);
    return HrCard(
      title: l.attendanceTabMonthly,
      trailing: MonthSwitcher(month: _month, onChanged: (m) => setState(() => _month = m)),
      child: HrAsync(
        value: data,
        onRetry: () => ref.invalidate(monthlySummaryProvider(_month)),
        data: (rows) {
          final sorted = [...rows]..sort((a, b) => (people[a.employeeId]?.fullNameAr ?? '').compareTo(people[b.employeeId]?.fullNameAr ?? ''));
          return sorted.isEmpty
              ? const HrEmpty()
              : HrDataTable(
                  columns: [
                    HrColumn(l.reportsColEmployee, size: ColumnSize.L),
                    HrColumn(l.reportsColPresentDays, numeric: true),
                    HrColumn(l.reportsColLateDays, numeric: true),
                    HrColumn(l.reportsColLateMinutes, numeric: true),
                    HrColumn(l.reportsColAbsentDays, numeric: true),
                    HrColumn(l.reportsColLeaveDays, numeric: true),
                    HrColumn(l.attendanceColWorked, numeric: true),
                    HrColumn(l.attendanceColOvertime, numeric: true),
                  ],
                  rows: [
                    for (final r in sorted)
                      [
                        Text(people[r.employeeId]?.name(lang) ?? '—'),
                        Text(n(r.present)),
                        Text(n(r.lateDays)),
                        Text(n(r.lateMinutes)),
                        Text(n(r.absent)),
                        Text(n(r.leave)),
                        Text(Fmt.hm(r.workedMinutes, lang)),
                        Text(Fmt.hm(r.overtimeMinutes, lang)),
                      ],
                  ],
                );
        },
      ),
    );
  }
}

class RegularizationsTab extends ConsumerWidget {
  const RegularizationsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final data = ref.watch(pendingRegularizationsProvider);
    final people = ref.watch(directoryByIdProvider);
    final readOnly = ref.watch(sessionProvider)?.readOnly ?? true;
    return HrCard(
      title: l.attendanceTabRegularizations,
      child: HrAsync(
        value: data,
        onRetry: () => ref.invalidate(pendingRegularizationsProvider),
        data: (rows) => rows.isEmpty
            ? HrEmpty(message: l.attendanceNoRegularizations, icon: Icons.task_alt)
            : Column(children: [
                for (final r in rows)
                  _DecisionRow(
                    title: people[r.employeeId]?.name(lang) ?? '—',
                    lines: [
                      Fmt.dayDate(r.workDate, lang),
                      '${l.attendanceRegRequested}: ${[if (r.requestedIn != null) '${l.profileColIn} ${Fmt.time(r.requestedIn, lang)}', if (r.requestedOut != null) '${l.profileColOut} ${Fmt.time(r.requestedOut, lang)}'].join(' · ')}',
                      '${l.commonReason}: ${r.reason}',
                    ],
                    chip: r.status.chip(l),
                    readOnly: readOnly,
                    color: c,
                    onDecide: (approve, note) => ref.read(attendanceDecisionsProvider).regularization(r.id, approve: approve, note: note),
                  ),
              ]),
      ),
    );
  }
}

class ExceptionsTab extends ConsumerWidget {
  const ExceptionsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final data = ref.watch(pendingExceptionsProvider);
    final people = ref.watch(directoryByIdProvider);
    final sites = {for (final s in ref.watch(sitesProvider).value ?? const <Site>[]) s.id: s};
    final readOnly = ref.watch(sessionProvider)?.readOnly ?? true;
    return HrCard(
      title: l.attendanceTabExceptions,
      child: HrAsync(
        value: data,
        onRetry: () => ref.invalidate(pendingExceptionsProvider),
        data: (rows) => rows.isEmpty
            ? HrEmpty(message: l.attendanceNoExceptions, icon: Icons.task_alt)
            : Column(children: [
                for (final e in rows)
                  _DecisionRow(
                    title: people[e.employeeId]?.name(lang) ?? '—',
                    lines: [
                      '${Fmt.dayDate(e.workDate, lang)} · ${Fmt.time(e.serverTime, lang)}',
                      [
                        if (sites[e.siteId] != null) l.attendanceFromSite(Fmt.number((e.distanceM ?? 0).round(), lang), pickName(lang, sites[e.siteId]!.nameAr, sites[e.siteId]!.nameEn)),
                        if (e.accuracyM != null) '±${l.commonMetersShort(Fmt.number(e.accuracyM!.round(), lang))}',
                      ].join(' · '),
                      if (e.exceptionReason != null) '${l.commonReason}: ${e.exceptionReason}',
                    ],
                    chip: HrStatusChip(label: l.statusOutOfZone, tone: HrTone.absent),
                    readOnly: readOnly,
                    color: c,
                    onDecide: (approve, note) => ref.read(attendanceDecisionsProvider).exception(e.id, approve: approve, note: note),
                  ),
              ]),
      ),
    );
  }
}

class _DecisionRow extends StatelessWidget {
  const _DecisionRow({required this.title, required this.lines, required this.chip, required this.readOnly, required this.color, required this.onDecide});
  final String title;
  final List<String> lines;
  final Widget chip;
  final bool readOnly;
  final HrColors color;
  final Future<void> Function(bool approve, String? note) onDecide;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Future<void> decide(bool approve) async {
      final note = await showHrConfirm(
        context,
        title: approve ? l.commonApprove : l.commonReject,
        body: '$title · ${lines.first}',
        confirmLabel: approve ? l.commonApprove : l.commonReject,
        destructive: !approve,
        withNote: true,
        noteLabel: l.attendanceDecisionNote,
      );
      if (note == null) return;
      try {
        await onDecide(approve, note.isEmpty ? null : note);
        if (context.mounted) showHrSnack(context, approve ? l.attendanceApproved : l.attendanceRejectedDone);
      } catch (_) {
        if (context.mounted) showHrSnack(context, l.commonErrorBody, error: true);
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: HrSpace.s12),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: color.border))),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: HrSpace.s12,
        runSpacing: HrSpace.s8,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisSize: MainAxisSize.min, children: [
                Text(title, style: HrType.label.copyWith(color: color.textPrimary)),
                const SizedBox(width: HrSpace.s8),
                Flexible(child: chip),
              ]),
              for (final line in lines.where((s) => s.isNotEmpty)) Text(line, style: HrType.caption.copyWith(color: color.textSecondary)),
            ]),
          ),
          if (!readOnly)
            Row(mainAxisSize: MainAxisSize.min, children: [
              HrControlButton(label: l.commonReject, onPressed: () => decide(false)),
              const SizedBox(width: HrSpace.s8),
              HrPrimaryButton(label: l.commonApprove, onPressed: () => decide(true)),
            ]),
        ],
      ),
    );
  }
}
