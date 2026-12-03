import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../attendance/presentation/attendance_tabs.dart' show MonthSwitcher;
import '../../auth/presentation/session_provider.dart';
import '../data/leaves_repository.dart';

/// Month heatmap of people on leave; week starts Saturday (design), weekend days greyed.
class LeaveCalendarCard extends ConsumerStatefulWidget {
  const LeaveCalendarCard({super.key});
  @override
  ConsumerState<LeaveCalendarCard> createState() => _LeaveCalendarCardState();
}

class _LeaveCalendarCardState extends ConsumerState<LeaveCalendarCard> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final entries = ref.watch(monthCalendarProvider(_month));
    final weekend = ref.watch(tenantProvider).value?.weekendDays ?? const [5, 6];
    // columns start Saturday: dow order 6,0,1,2,3,4,5
    const order = [6, 0, 1, 2, 3, 4, 5];
    final short = [l.dowShortSun, l.dowShortMon, l.dowShortTue, l.dowShortWed, l.dowShortThu, l.dowShortFri, l.dowShortSat];
    final names = [l.dowSun, l.dowMon, l.dowTue, l.dowWed, l.dowThu, l.dowFri, l.dowSat];
    return HrCard(
      title: l.leavesCalendar(Fmt.month(_month, lang)),
      trailing: MonthSwitcher(month: _month, onChanged: (m) => setState(() => _month = m)),
      child: HrAsync(
        value: entries,
        onRetry: () => ref.invalidate(monthCalendarProvider(_month)),
        data: (list) {
          final counts = leaveCounts(_month, list);
          final first = DateTime(_month.year, _month.month);
          final lead = order.indexOf(first.weekday % 7);
          final maxCount = counts.values.fold(0, (a, b) => a > b ? a : b);
          final cells = <Widget>[
            for (final d in order) Center(child: Text(short[d], style: HrType.overline.copyWith(color: c.textSecondary))),
            for (var i = 0; i < lead; i++) const SizedBox(),
            for (var day = 1; day <= counts.length; day++)
              () {
                final date = DateTime(_month.year, _month.month, day);
                final dow = date.weekday % 7;
                final isWeekend = weekend.contains(dow);
                final k = counts[day]!;
                final strong = maxCount > 0 && k >= (maxCount * 0.66).ceil() && k > 0;
                final bg = isWeekend ? Colors.transparent : (k == 0 ? c.bgApp : (strong ? c.leave : c.leaveBg));
                return Semantics(
                  label: '${names[dow]} ${Fmt.shortDate(date, lang)}: ${isWeekend ? l.statusWeekend : l.leavesOnLeaveCount(Fmt.number(k, lang))}',
                  excludeSemantics: true,
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(HrRadius.sm)),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(Fmt.number(day, lang), style: HrType.caption.copyWith(color: isWeekend ? c.textTertiary : (strong ? c.onPrimary : c.textPrimary))),
                      if (!isWeekend && k > 0)
                        Text(Fmt.number(k, lang), style: HrType.overline.copyWith(color: strong ? c.onPrimary : c.leaveText)),
                    ]),
                  ),
                );
              }(),
          ];
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            GridView.count(crossAxisCount: 7, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), childAspectRatio: 1.1, children: cells),
            const SizedBox(height: HrSpace.s8),
            Row(children: [
              HrDot(color: c.leave, size: 10),
              const SizedBox(width: 6),
              Text(l.leavesCalendarLegend, style: HrType.caption.copyWith(color: c.textSecondary)),
            ]),
          ]);
        },
      ),
    );
  }
}

class UpcomingHolidaysCard extends ConsumerWidget {
  const UpcomingHolidaysCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final today = DateTime.now();
    final list = (ref.watch(holidaysProvider).value ?? const <Holiday>[])
        .where((h) => !h.date.isBefore(DateTime(today.year, today.month, today.day)))
        .take(4)
        .toList();
    return HrCard(
      title: l.leavesUpcomingHolidays,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (list.isEmpty) const HrEmpty(),
        for (final h in list)
          Container(
            padding: const EdgeInsets.symmetric(vertical: HrSpace.s8),
            decoration: BoxDecoration(border: Border(top: BorderSide(color: c.border))),
            child: Row(children: [
              Expanded(child: Text(pickName(lang, h.nameAr, h.nameEn), style: HrType.bodySmall.copyWith(color: c.textPrimary))),
              Text(Fmt.dayDate(h.date, lang), style: HrType.caption.copyWith(color: c.textSecondary)),
            ]),
          ),
        const SizedBox(height: HrSpace.s8),
        Text(l.leavesHolidaysNote, style: HrType.caption.copyWith(color: c.textTertiary)),
      ]),
    );
  }
}

class HolidaysTab extends ConsumerWidget {
  const HolidaysTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    final holidays = ref.watch(holidaysProvider);
    final session = ref.watch(sessionProvider);
    final readOnly = session?.readOnly ?? true;
    return HrCard(
      title: l.leavesTabHolidays,
      trailing: readOnly ? null : HrPrimaryButton(label: l.leavesHolidayAdd, icon: Icons.add, onPressed: () => _add(context, ref, session!.tenantId!)),
      child: HrAsync(
        value: holidays,
        onRetry: () => ref.invalidate(holidaysProvider),
        data: (list) => list.isEmpty
            ? const HrEmpty()
            : HrDataTable(
                minWidth: 560,
                columns: [HrColumn(l.leavesHolidayDate), HrColumn(l.leavesHolidayName, size: ColumnSize.L), if (!readOnly) const HrColumn('', size: ColumnSize.S)],
                rows: [
                  for (final h in list)
                    [
                      Text(Fmt.dayDate(h.date, lang) + Fmt.digits(' ${h.date.year}', lang)),
                      Text(pickName(lang, h.nameAr, h.nameEn)),
                      if (!readOnly)
                        IconButton(
                          tooltip: l.commonDelete,
                          icon: const Icon(Icons.delete_outline, size: 18),
                          onPressed: () async {
                            final ok = await showHrConfirm(context, title: l.commonDelete, body: pickName(lang, h.nameAr, h.nameEn), confirmLabel: l.commonDelete, destructive: true);
                            if (ok != null) await ref.read(leaveActionsProvider).deleteHoliday(h.id);
                          },
                        ),
                    ],
                ],
              ),
      ),
    );
  }

  Future<void> _add(BuildContext context, WidgetRef ref, String tenantId) async {
    final l = context.l10n;
    final nameAr = TextEditingController();
    final nameEn = TextEditingController();
    DateTime? date;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l.leavesHolidayAdd),
          content: SizedBox(
            width: 380,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              InkWell(
                onTap: () async {
                  final d = await showDatePicker(context: context, firstDate: DateTime(2020), lastDate: DateTime(2100), initialDate: DateTime.now());
                  if (d != null) setState(() => date = d);
                },
                child: InputDecorator(
                  decoration: InputDecoration(labelText: l.leavesHolidayDate),
                  child: Text(date == null ? '—' : Fmt.dayDate(date!, context.lang)),
                ),
              ),
              const SizedBox(height: HrSpace.s12),
              TextField(controller: nameAr, decoration: InputDecoration(labelText: '${l.leavesHolidayName} (AR)')),
              const SizedBox(height: HrSpace.s12),
              TextField(controller: nameEn, decoration: InputDecoration(labelText: '${l.leavesHolidayName} (EN)')),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.commonCancel)),
            FilledButton(onPressed: () => Navigator.pop(context, date != null && nameAr.text.trim().isNotEmpty), child: Text(l.commonSave)),
          ],
        ),
      ),
    );
    if (ok == true && date != null) {
      try {
        await ref.read(leaveActionsProvider).addHoliday(tenantId, date!, nameAr.text.trim(), nameEn.text.trim().isEmpty ? null : nameEn.text.trim());
      } catch (_) {
        if (context.mounted) showHrSnack(context, l.commonErrorBody, error: true);
      }
    }
  }
}

class BalancesTab extends ConsumerStatefulWidget {
  const BalancesTab({super.key});
  @override
  ConsumerState<BalancesTab> createState() => _BalancesTabState();
}

class _BalancesTabState extends ConsumerState<BalancesTab> {
  int _year = DateTime.now().year;
  String? _type;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = context.lang;
    final types = ref.watch(leaveTypesProvider).value ?? const <LeaveType>[];
    final typeId = _type ?? types.where((t) => t.code == 'annual').firstOrNull?.id ?? types.firstOrNull?.id;
    final balances = ref.watch(balancesProvider(_year));
    final people = ref.watch(directoryByIdProvider);
    final readOnly = ref.watch(sessionProvider)?.readOnly ?? true;
    String n(double v) => Fmt.number(v, lang, decimals: v == v.roundToDouble() ? 0 : 1);
    return HrCard(
      title: l.leavesTabBalances,
      trailing: Wrap(spacing: HrSpace.s8, children: [
        HrFilterDropdown<String>(
          allLabel: l.commonAllTypes,
          items: [for (final t in types.where((t) => t.tracksBalance)) (t.id, pickName(lang, t.nameAr, t.nameEn))],
          value: typeId,
          onChanged: (v) => setState(() => _type = v),
        ),
        HrFilterDropdown<int>(
          allLabel: Fmt.number(_year, lang),
          items: [for (final y in [_year - 1, _year, _year + 1]) (y, Fmt.digits('$y', lang))],
          value: _year,
          onChanged: (v) => setState(() => _year = v ?? _year),
        ),
      ]),
      child: HrAsync(
        value: balances,
        onRetry: () => ref.invalidate(balancesProvider(_year)),
        data: (all) {
          final rows = all.where((b) => typeId == null || b.leaveTypeId == typeId).toList()
            ..sort((a, b) => (people[a.employeeId]?.fullNameAr ?? '').compareTo(people[b.employeeId]?.fullNameAr ?? ''));
          if (rows.isEmpty) return const HrEmpty();
          return HrDataTable(
            minWidth: 860,
            columns: [
              HrColumn(l.leavesColEmployee, size: ColumnSize.L),
              HrColumn(l.leavesBalanceEntitled, numeric: true),
              HrColumn(l.leavesBalanceCarried, numeric: true),
              HrColumn(l.leavesBalanceAdjusted, numeric: true),
              HrColumn(l.leavesBalanceUsed, numeric: true),
              HrColumn(l.leavesBalancePending, numeric: true),
              HrColumn(l.leavesBalanceAvailable, numeric: true),
              if (!readOnly) const HrColumn('', size: ColumnSize.S),
            ],
            rows: [
              for (final b in rows)
                [
                  Text(people[b.employeeId]?.name(lang) ?? '—'),
                  Text(n(b.entitled)),
                  Text(n(b.carried)),
                  Text(n(b.adjusted)),
                  Text(n(b.used)),
                  Text(n(b.pending)),
                  Text(n(b.available), style: HrType.bodyStrong),
                  if (!readOnly)
                    IconButton(tooltip: l.leavesAdjust, icon: const Icon(Icons.tune, size: 18), onPressed: () => _adjust(b, people[b.employeeId]?.name(lang) ?? '')),
                ],
            ],
          );
        },
      ),
    );
  }

  Future<void> _adjust(LeaveBalance b, String name) async {
    final l = context.l10n;
    final ctrl = TextEditingController(text: b.adjusted.toString());
    final value = await showDialog<double>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${l.leavesAdjust} · $name'),
        content: SizedBox(
          width: 360,
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            TextField(
              controller: ctrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              decoration: InputDecoration(labelText: l.leavesBalanceAdjusted),
            ),
            const SizedBox(height: HrSpace.s8),
            Text(l.leavesAdjustHint, style: HrType.caption.copyWith(color: context.hr.textSecondary)),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonCancel)),
          FilledButton(onPressed: () => Navigator.pop(context, double.tryParse(ctrl.text.trim())), child: Text(l.commonSave)),
        ],
      ),
    );
    if (value == null) return;
    try {
      await ref.read(leaveActionsProvider).setAdjusted(b.id, value, _year);
    } catch (_) {
      if (mounted) showHrSnack(context, l.commonErrorBody, error: true);
    }
  }
}
