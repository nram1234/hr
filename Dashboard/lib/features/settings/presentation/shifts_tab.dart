import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/presentation/session_provider.dart';
import '../../employees/presentation/employee_actions.dart' show dowLabel;
import '../data/settings_repository.dart';

String hhmm(String? t) => t == null || t.length < 5 ? '—' : t.substring(0, 5);

/// Shifts: fixed (incl. night shifts crossing midnight) and flexible; grace, break, work days.
class ShiftsTab extends ConsumerWidget {
  const ShiftsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    final shifts = ref.watch(shiftsProvider);
    final readOnly = ref.watch(sessionProvider)?.readOnly ?? true;
    return HrCard(
      title: l.settingsTabShifts,
      trailing: readOnly ? null : HrPrimaryButton(label: l.settingsAddShift, icon: Icons.add, onPressed: () => openShiftDialog(context, null)),
      child: HrAsync(
        value: shifts,
        onRetry: () => ref.invalidate(shiftsProvider),
        data: (list) => list.isEmpty
            ? const HrEmpty()
            : HrDataTable(
                minWidth: 860,
                onRowTap: readOnly ? null : (i) => openShiftDialog(context, list[i]),
                columns: [
                  HrColumn(l.settingsShiftName, size: ColumnSize.L),
                  HrColumn('${l.settingsShiftStart} – ${l.settingsShiftEnd}'),
                  HrColumn(l.settingsShiftGrace, numeric: true),
                  HrColumn(l.settingsShiftBreak, numeric: true),
                  HrColumn(l.settingsShiftDays, size: ColumnSize.L),
                  HrColumn(l.profileColStatus),
                ],
                rows: [
                  for (final s in list)
                    [
                      Text(pickName(lang, s.nameAr, s.nameEn)),
                      Text(s.flexible
                          ? '${l.settingsShiftFlexible} · ${Fmt.hm(s.requiredMinutes ?? 0, lang)}'
                          : Fmt.digits('${hhmm(s.startTime)} – ${hhmm(s.endTime)}', lang)),
                      Text(s.graceMinutes == null ? '—' : Fmt.number(s.graceMinutes!, lang)),
                      Text(Fmt.number(s.breakMinutes, lang)),
                      Text([for (final d in s.workDays) dowLabel(l, d)].join('، '), overflow: TextOverflow.ellipsis),
                      Wrap(spacing: 4, children: [
                        if (s.crossesMidnight ?? false) HrStatusChip(label: l.settingsShiftNight, tone: HrTone.remote),
                        HrStatusChip(label: s.active ? l.employeesStatusActive : l.employeesStatusSuspended, tone: s.active ? HrTone.ok : HrTone.neutral),
                      ]),
                    ],
                ],
              ),
      ),
    );
  }
}

Future<void> openShiftDialog(BuildContext context, Shift? shift) => showDialog<void>(context: context, builder: (_) => ShiftDialog(shift: shift));

class ShiftDialog extends ConsumerStatefulWidget {
  const ShiftDialog({super.key, this.shift});
  final Shift? shift;
  @override
  ConsumerState<ShiftDialog> createState() => _ShiftDialogState();
}

class _ShiftDialogState extends ConsumerState<ShiftDialog> {
  late final _nameAr = TextEditingController(text: widget.shift?.nameAr ?? '');
  late final _nameEn = TextEditingController(text: widget.shift?.nameEn ?? '');
  late final _grace = TextEditingController(text: widget.shift?.graceMinutes?.toString() ?? '15');
  late final _break = TextEditingController(text: (widget.shift?.breakMinutes ?? 60).toString());
  late final _required = TextEditingController(text: ((widget.shift?.requiredMinutes ?? 480) / 60).toString());
  late bool _flexible = widget.shift?.flexible ?? false;
  late bool _active = widget.shift?.active ?? true;
  late TimeOfDay _start = _parse(widget.shift?.startTime) ?? const TimeOfDay(hour: 9, minute: 0);
  late TimeOfDay _end = _parse(widget.shift?.endTime) ?? const TimeOfDay(hour: 17, minute: 0);
  late final Set<int> _days = {...?widget.shift?.workDays, if (widget.shift == null) ...[0, 1, 2, 3, 4]};
  String? _error;
  bool _busy = false;

  static TimeOfDay? _parse(String? t) {
    if (t == null || t.length < 5) return null;
    return TimeOfDay(hour: int.parse(t.substring(0, 2)), minute: int.parse(t.substring(3, 5)));
  }

  static String _fmt(TimeOfDay t) => '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}:00';

  @override
  void dispose() {
    for (final c in [_nameAr, _nameEn, _grace, _break, _required]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    final grace = int.tryParse(_grace.text.trim());
    final brk = int.tryParse(_break.text.trim()) ?? 0;
    final req = double.tryParse(_required.text.trim());
    if (_nameAr.text.trim().isEmpty || _days.isEmpty || (!_flexible && _start == _end) || (_flexible && (req == null || req <= 0 || req > 24))) {
      setState(() => _error = l.commonRequired);
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(settingsRepositoryProvider).saveShift(
            Shift(
              id: widget.shift?.id ?? '',
              tenantId: ref.read(sessionProvider)!.tenantId!,
              nameAr: _nameAr.text.trim(),
              nameEn: _nameEn.text.trim().isEmpty ? null : _nameEn.text.trim(),
              flexible: _flexible,
              startTime: _fmt(_start),
              endTime: _fmt(_end),
              requiredMinutes: _flexible ? (req! * 60).round() : null,
              graceMinutes: grace,
              breakMinutes: brk,
              workDays: (_days.toList()..sort()),
              active: _active,
            ),
            isNew: widget.shift == null,
          );
      if (mounted) Navigator.pop(context);
    } catch (_) {
      setState(() => _error = l.commonErrorBody);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final night = !_flexible && (_end.hour * 60 + _end.minute) <= (_start.hour * 60 + _start.minute);
    Widget time(String label, TimeOfDay v, ValueChanged<TimeOfDay> set) => Expanded(
          child: InkWell(
            onTap: () async {
              final t = await showTimePicker(context: context, initialTime: v);
              if (t != null) setState(() => set(t));
            },
            child: InputDecorator(decoration: InputDecoration(labelText: label), child: Text(Fmt.digits(_fmt(v).substring(0, 5), lang))),
          ),
        );
    return AlertDialog(
      title: Text(widget.shift == null ? l.settingsAddShift : pickName(lang, widget.shift!.nameAr, widget.shift!.nameEn)),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            TextField(controller: _nameAr, decoration: InputDecoration(labelText: l.settingsShiftName)),
            const SizedBox(height: HrSpace.s12),
            TextField(controller: _nameEn, decoration: InputDecoration(labelText: '${l.settingsShiftName} (EN)')),
            SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(l.settingsShiftFlexible), value: _flexible, onChanged: (v) => setState(() => _flexible = v)),
            if (_flexible)
              TextField(controller: _required, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.settingsShiftRequired))
            else ...[
              Row(children: [time(l.settingsShiftStart, _start, (t) => _start = t), const SizedBox(width: HrSpace.s12), time(l.settingsShiftEnd, _end, (t) => _end = t)]),
              if (night) Padding(padding: const EdgeInsets.only(top: HrSpace.s8), child: HrStatusChip(label: l.settingsShiftNight, tone: HrTone.remote)),
            ],
            const SizedBox(height: HrSpace.s12),
            Row(children: [
              Expanded(child: TextField(controller: _grace, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.settingsShiftGrace))),
              const SizedBox(width: HrSpace.s12),
              Expanded(child: TextField(controller: _break, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.settingsShiftBreak))),
            ]),
            const SizedBox(height: HrSpace.s12),
            Text(l.settingsShiftDays, style: HrType.label.copyWith(color: c.textSecondary)),
            const SizedBox(height: HrSpace.s8),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final d in const [6, 0, 1, 2, 3, 4, 5])
                FilterChip(label: Text(dowLabel(l, d)), selected: _days.contains(d), onSelected: (v) => setState(() => v ? _days.add(d) : _days.remove(d))),
            ]),
            SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(l.employeesStatusActive), value: _active, onChanged: (v) => setState(() => _active = v)),
            if (_error != null) Text(_error!, style: HrType.bodySmall.copyWith(color: c.absentText)),
          ]),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonCancel)),
        HrPrimaryButton(label: l.commonSave, busy: _busy, onPressed: _save),
      ],
    );
  }
}
