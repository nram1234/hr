import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/presentation/session_provider.dart';
import '../data/settings_repository.dart';

/// Leave policies: each type's accrual (per year / monthly / by service years), carry-over, expiry, attachment,
/// approval path. Values are company policy (Q4) — the law note reminds HR to verify them.
class LeavePoliciesTab extends ConsumerWidget {
  const LeavePoliciesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final types = ref.watch(leaveTypesProvider);
    final readOnly = ref.watch(sessionProvider)?.readOnly ?? true;
    return HrCard(
      title: l.settingsTabLeavePolicies,
      trailing: readOnly ? null : HrPrimaryButton(label: l.settingsAddLeaveType, icon: Icons.add, onPressed: () => openLeaveTypeDialog(context, null)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(
          padding: const EdgeInsets.all(HrSpace.s12),
          decoration: BoxDecoration(color: c.delayBg, borderRadius: BorderRadius.circular(HrRadius.webControl)),
          child: Text(l.settingsLeaveLawNote, style: HrType.bodySmall.copyWith(color: c.delayText)),
        ),
        const SizedBox(height: HrSpace.s12),
        HrAsync(
          value: types,
          onRetry: () => ref.invalidate(leaveTypesProvider),
          data: (list) => HrDataTable(
            onRowTap: readOnly ? null : (i) => openLeaveTypeDialog(context, list[i]),
            columns: [
              HrColumn(l.settingsLeaveTypeName, size: ColumnSize.L),
              HrColumn(l.settingsLeavePerYear, numeric: true),
              HrColumn(l.settingsLeaveCarryMax, numeric: true),
              HrColumn(l.leavesColPath, size: ColumnSize.L),
              HrColumn(l.leavesColNotes, size: ColumnSize.L),
            ],
            rows: [
              for (final t in list)
                [
                  Text(pickName(lang, t.nameAr, t.nameEn)),
                  Text(t.tracksBalance ? Fmt.number((t.accrual['per_year'] as num?) ?? 0, lang) : '—'),
                  Text(t.carryOverMax == null ? '—' : Fmt.number(t.carryOverMax!, lang)),
                  Text(t.requiresHrApproval ? '${l.roleTeamLead} ← ${l.roleHr}' : l.roleTeamLead),
                  Wrap(spacing: 4, runSpacing: 4, children: [
                    if (!t.paid) HrStatusChip(label: l.settingsLeavePaid, tone: HrTone.neutral),
                    if (t.requiresAttachment) HrStatusChip(label: l.settingsLeaveAttachment, tone: HrTone.leave),
                    if (t.accrual['monthly'] == true) HrStatusChip(label: l.settingsLeaveMonthly, tone: HrTone.brand),
                    if ((t.accrual['by_service_years'] as List?)?.isNotEmpty ?? false) HrStatusChip(label: l.settingsLeaveServiceTiers, tone: HrTone.brand),
                    if (!t.active) HrStatusChip(label: l.employeesStatusSuspended, tone: HrTone.neutral),
                  ]),
                ],
            ],
          ),
        ),
      ]),
    );
  }
}

Future<void> openLeaveTypeDialog(BuildContext context, LeaveType? type) => showDialog<void>(context: context, builder: (_) => LeaveTypeDialog(type: type));

class LeaveTypeDialog extends ConsumerStatefulWidget {
  const LeaveTypeDialog({super.key, this.type});
  final LeaveType? type;
  @override
  ConsumerState<LeaveTypeDialog> createState() => _LeaveTypeDialogState();
}

class _LeaveTypeDialogState extends ConsumerState<LeaveTypeDialog> {
  late final LeaveType _t = widget.type ?? const LeaveType(id: '', tenantId: '', code: '', nameAr: '');
  late final _code = TextEditingController(text: _t.code);
  late final _nameAr = TextEditingController(text: _t.nameAr);
  late final _nameEn = TextEditingController(text: _t.nameEn ?? '');
  late final _perYear = TextEditingController(text: '${_t.accrual['per_year'] ?? 0}');
  late final _carry = TextEditingController(text: _t.carryOverMax?.toString() ?? '');
  late final _expiry = TextEditingController(text: _t.expiresAfterMonths?.toString() ?? '');
  late final _maxReq = TextEditingController(text: _t.maxDaysPerRequest?.toString() ?? '');
  late bool _paid = _t.paid, _tracks = _t.tracksBalance, _attach = _t.requiresAttachment, _hr = _t.requiresHrApproval;
  late bool _weekends = _t.countsWeekends, _half = _t.allowsHalfDay, _active = _t.active, _monthly = _t.accrual['monthly'] == true;
  late final List<(TextEditingController, TextEditingController)> _tiers = [
    for (final tier in (_t.accrual['by_service_years'] as List?) ?? const [])
      (TextEditingController(text: '${(tier as Map)['years']}'), TextEditingController(text: '${tier['days']}')),
  ];
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_code, _nameAr, _nameEn, _perYear, _carry, _expiry, _maxReq]) {
      c.dispose();
    }
    for (final (a, b) in _tiers) {
      a.dispose();
      b.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    final code = _code.text.trim().toLowerCase();
    if (_nameAr.text.trim().isEmpty || !RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(code)) {
      setState(() => _error = '${l.settingsLeaveCode} / ${l.settingsLeaveTypeName}: ${l.commonRequired}');
      return;
    }
    double? numOrNull(TextEditingController c) => c.text.trim().isEmpty ? null : double.tryParse(c.text.trim());
    final tiers = [
      for (final (y, d) in _tiers)
        if (int.tryParse(y.text.trim()) != null && double.tryParse(d.text.trim()) != null) {'years': int.parse(y.text.trim()), 'days': double.parse(d.text.trim())},
    ]..sort((a, b) => (a['years']! as int).compareTo(b['years']! as int));
    setState(() => _busy = true);
    try {
      await ref.read(settingsRepositoryProvider).saveLeaveType(
            _t.copyWith(
              tenantId: ref.read(sessionProvider)!.tenantId!,
              code: code,
              nameAr: _nameAr.text.trim(),
              nameEn: _nameEn.text.trim().isEmpty ? null : _nameEn.text.trim(),
              paid: _paid,
              tracksBalance: _tracks,
              requiresAttachment: _attach,
              requiresHrApproval: _hr,
              countsWeekends: _weekends,
              allowsHalfDay: _half,
              active: _active,
              accrual: {'per_year': double.tryParse(_perYear.text.trim()) ?? 0, 'monthly': _monthly, 'by_service_years': tiers},
              carryOverMax: numOrNull(_carry),
              expiresAfterMonths: numOrNull(_expiry)?.round(),
              maxDaysPerRequest: numOrNull(_maxReq),
            ),
            isNew: widget.type == null,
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
    Widget sw(String label, bool v, ValueChanged<bool> on) =>
        SwitchListTile(contentPadding: EdgeInsets.zero, dense: true, title: Text(label, style: HrType.bodySmall), value: v, onChanged: (x) => setState(() => on(x)));
    Widget num(TextEditingController ctrl, String label) =>
        Expanded(child: TextField(controller: ctrl, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: InputDecoration(labelText: label)));
    return AlertDialog(
      title: Text(widget.type == null ? l.settingsAddLeaveType : pickName(lang, _t.nameAr, _t.nameEn)),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(child: TextField(controller: _nameAr, decoration: InputDecoration(labelText: l.settingsLeaveTypeName))),
              const SizedBox(width: HrSpace.s12),
              Expanded(child: TextField(controller: _nameEn, decoration: InputDecoration(labelText: '${l.settingsLeaveTypeName} (EN)'))),
            ]),
            const SizedBox(height: HrSpace.s12),
            TextField(controller: _code, enabled: widget.type == null, textDirection: TextDirection.ltr, decoration: InputDecoration(labelText: l.settingsLeaveCode, hintText: 'annual')),
            sw(l.settingsLeaveTracksBalance, _tracks, (v) => _tracks = v),
            if (_tracks) ...[
              Row(children: [num(_perYear, l.settingsLeavePerYear), const SizedBox(width: HrSpace.s12), Expanded(child: sw(l.settingsLeaveMonthly, _monthly, (v) => _monthly = v))]),
              const SizedBox(height: HrSpace.s8),
              Text(l.settingsLeaveServiceTiers, style: HrType.label.copyWith(color: c.textSecondary)),
              for (var i = 0; i < _tiers.length; i++)
                Row(children: [
                  num(_tiers[i].$1, l.settingsLeaveTierYears),
                  const SizedBox(width: HrSpace.s8),
                  num(_tiers[i].$2, l.settingsLeavePerYear),
                  IconButton(tooltip: l.commonDelete, icon: const Icon(Icons.close, size: 18), onPressed: () => setState(() => _tiers.removeAt(i))),
                ]),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(l.commonAdd),
                  onPressed: () => setState(() => _tiers.add((TextEditingController(text: '10'), TextEditingController(text: '30')))),
                ),
              ),
              Row(children: [num(_carry, l.settingsLeaveCarryMax), const SizedBox(width: HrSpace.s12), num(_expiry, l.settingsLeaveExpiry)]),
            ],
            const SizedBox(height: HrSpace.s8),
            Row(children: [num(_maxReq, l.settingsLeaveMaxPerRequest), const Spacer()]),
            sw(l.settingsLeavePaid, _paid, (v) => _paid = v),
            sw(l.settingsLeaveAttachment, _attach, (v) => _attach = v),
            sw(l.settingsLeaveHrApproval, _hr, (v) => _hr = v),
            sw(l.settingsLeaveWeekends, _weekends, (v) => _weekends = v),
            sw(l.settingsLeaveHalfDay, _half, (v) => _half = v),
            sw(l.employeesStatusActive, _active, (v) => _active = v),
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
