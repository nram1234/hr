import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/presentation/session_provider.dart';
import '../data/employees_repository.dart';
import 'import_dialog.dart';

final _emailRe = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
final _phoneRe = RegExp(r'^\+?[0-9]{7,15}$');

String dowLabel(AppLocalizations l, int d) => [l.dowSun, l.dowMon, l.dowTue, l.dowWed, l.dowThu, l.dowFri, l.dowSat][d];

/// Add / edit employee (side dialog). Returns the saved id.
Future<String?> openEmployeeForm(BuildContext context, {String? employeeId}) =>
    showDialog<String>(context: context, builder: (_) => EmployeeFormDialog(employeeId: employeeId));

Future<void> openImport(BuildContext context) => showDialog<void>(context: context, builder: (_) => const ImportDialog());

/// Invite employees that have no account yet.
Future<void> openInvite(BuildContext context, WidgetRef ref) async {
  final l = context.l10n;
  final repo = ref.read(employeesRepositoryProvider);
  final pending = await repo.invitable();
  if (!context.mounted) return;
  if (pending.isEmpty) {
    showHrSnack(context, l.commonEmpty);
    return;
  }
  final chosen = await showDialog<List<String>>(context: context, builder: (_) => _InvitePicker(employees: pending));
  if (chosen == null || chosen.isEmpty || !context.mounted) return;
  await sendInvites(context, ref, chosen);
}

Future<void> sendInvites(BuildContext context, WidgetRef ref, List<String> ids) async {
  final l = context.l10n;
  try {
    final r = await ref.read(employeesRepositoryProvider).invite(ids, redirectTo: '${Uri.base.origin}${Routes.setPassword}');
    if (context.mounted) showHrSnack(context, l.employeesInviteSent(Fmt.number(r.invited, context.lang)));
  } on InviteUnavailable {
    if (context.mounted) showHrSnack(context, l.employeesInviteUnavailable, error: true);
  } catch (_) {
    if (context.mounted) showHrSnack(context, l.commonErrorBody, error: true);
  }
}

class _InvitePicker extends StatefulWidget {
  const _InvitePicker({required this.employees});
  final List<Employee> employees;
  @override
  State<_InvitePicker> createState() => _InvitePickerState();
}

class _InvitePickerState extends State<_InvitePicker> {
  late final _selected = {for (final e in widget.employees) e.id};

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = context.lang;
    return AlertDialog(
      title: Text(l.employeesInvite),
      content: SizedBox(
        width: 420,
        height: 360,
        child: ListView(children: [
          for (final e in widget.employees)
            CheckboxListTile(
              value: _selected.contains(e.id),
              onChanged: (v) => setState(() => v == true ? _selected.add(e.id) : _selected.remove(e.id)),
              title: Text(pickName(lang, e.fullNameAr, e.fullNameEn)),
              subtitle: Text(e.email ?? e.phone ?? '', textDirection: TextDirection.ltr),
            ),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonCancel)),
        FilledButton(onPressed: _selected.isEmpty ? null : () => Navigator.pop(context, _selected.toList()), child: Text(l.employeesInvite)),
      ],
    );
  }
}

class EmployeeFormDialog extends ConsumerStatefulWidget {
  const EmployeeFormDialog({super.key, this.employeeId});
  final String? employeeId;

  @override
  ConsumerState<EmployeeFormDialog> createState() => _EmployeeFormDialogState();
}

class _EmployeeFormDialogState extends ConsumerState<EmployeeFormDialog> {
  final _form = GlobalKey<FormState>();
  final _nameAr = TextEditingController();
  final _nameEn = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _no = TextEditingController();
  final _title = TextEditingController();
  String? _dept, _branch, _manager, _shift;
  WorkType _type = WorkType.office;
  EmployeeStatus _status = EmployeeStatus.invited;
  DateTime? _hired;
  Map<String, String> _hybrid = {};
  Set<String> _sites = {};
  Employee? _original;
  bool _loading = true;
  bool _busy = false;
  String? _error;

  bool get _isNew => widget.employeeId == null;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!_isNew) {
      final repo = ref.read(employeesRepositoryProvider);
      final e = await repo.get(widget.employeeId!);
      final sites = await repo.siteIdsOf(e.id);
      _original = e;
      _nameAr.text = e.fullNameAr;
      _nameEn.text = e.fullNameEn ?? '';
      _email.text = e.email ?? '';
      _phone.text = e.phone ?? '';
      _no.text = e.employeeNo ?? '';
      _title.text = e.jobTitle ?? '';
      _dept = e.departmentId;
      _branch = e.branchId;
      _manager = e.managerId;
      _shift = e.shiftId;
      _type = e.workType;
      _status = e.status;
      _hired = e.hiredAt;
      _hybrid = {...?e.hybridSchedule};
      _sites = sites.toSet();
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  void dispose() {
    for (final c in [_nameAr, _nameEn, _email, _phone, _no, _title]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _t(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final session = ref.read(sessionProvider)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    final draft = Employee(
      id: _original?.id ?? '',
      tenantId: session.tenantId!,
      fullNameAr: _nameAr.text.trim(),
      fullNameEn: _t(_nameEn),
      email: _t(_email)?.toLowerCase(),
      phone: _t(_phone)?.replaceAll(RegExp(r'[\s\-()]'), ''),
      employeeNo: _t(_no),
      jobTitle: _t(_title),
      departmentId: _dept,
      branchId: _branch,
      managerId: _manager,
      shiftId: _shift,
      workType: _type,
      hybridSchedule: _type == WorkType.hybrid ? _hybrid : null,
      hiredAt: _hired,
      status: _status,
    );
    try {
      final id = await ref.read(employeesRepositoryProvider).save(
            draft,
            isNew: _isNew,
            siteIds: _type == WorkType.field || _type == WorkType.hybrid ? _sites.toList() : const [],
          );
      ref.invalidate(employeePageProvider);
      ref.invalidate(directoryProvider);
      if (mounted) Navigator.pop(context, id);
    } catch (e) {
      setState(() => _error = context.l10n.commonErrorBody);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final departments = ref.watch(departmentsProvider).value ?? const <Department>[];
    final branches = ref.watch(branchesProvider).value ?? const <Branch>[];
    final shifts = ref.watch(shiftsProvider).value ?? const <Shift>[];
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    final people = (ref.watch(directoryProvider).value ?? const <DirectoryEntry>[]).where((d) => d.id != widget.employeeId).toList();
    final weekend = ref.watch(tenantProvider).value?.weekendDays ?? const [5, 6];

    Widget field(TextEditingController ctrl, String label, {String? Function(String?)? validator, bool ltr = false}) => TextFormField(
          controller: ctrl,
          textDirection: ltr ? TextDirection.ltr : null,
          decoration: InputDecoration(labelText: label),
          validator: validator,
        );
    Widget pick<T>(String label, T? value, List<(T, String)> items, ValueChanged<T?> onChanged, {bool allowNone = true}) =>
        DropdownButtonFormField<T>(
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(labelText: label),
          items: [
            if (allowNone) DropdownMenuItem<T>(child: Text('—', style: HrType.body.copyWith(color: c.textTertiary))),
            for (final (v, t) in items) DropdownMenuItem<T>(value: v, child: Text(t, overflow: TextOverflow.ellipsis)),
          ],
          onChanged: onChanged,
        );
    Widget row(List<Widget> children) => LayoutBuilder(
          builder: (context, box) => box.maxWidth < 480
              ? Column(children: [for (final w in children) Padding(padding: const EdgeInsets.only(bottom: HrSpace.s12), child: w)])
              : Padding(
                  padding: const EdgeInsets.only(bottom: HrSpace.s12),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    for (var i = 0; i < children.length; i++) ...[if (i > 0) const SizedBox(width: HrSpace.s12), Expanded(child: children[i])],
                  ]),
                ),
        );

    return Dialog(
      insetPadding: const EdgeInsets.all(HrSpace.s24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680, maxHeight: 760),
        child: _loading
            ? const Padding(padding: EdgeInsets.all(HrSpace.s32), child: HrSkeleton(lines: 6))
            : Form(
                key: _form,
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(HrSpace.s24, HrSpace.s20, HrSpace.s24, HrSpace.s8),
                    child: Text(_isNew ? l.employeesFormTitleNew : l.employeesFormTitleEdit, style: HrType.titleMedium.copyWith(color: c.textPrimary)),
                  ),
                  Flexible(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: HrSpace.s24, vertical: HrSpace.s8),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        row([
                          field(_nameAr, l.employeesFieldNameAr, validator: (v) => (v ?? '').trim().isEmpty ? l.commonRequired : null),
                          field(_nameEn, l.employeesFieldNameEn),
                        ]),
                        row([
                          field(_email, l.employeesFieldEmail, ltr: true, validator: (v) {
                            final t = (v ?? '').trim();
                            if (t.isEmpty && _phone.text.trim().isEmpty) return l.employeesEmailOrPhone;
                            if (t.isNotEmpty && !_emailRe.hasMatch(t)) return l.employeesInvalidEmail;
                            return null;
                          }),
                          field(_phone, l.employeesFieldPhone, ltr: true, validator: (v) {
                            final t = (v ?? '').replaceAll(RegExp(r'[\s\-()]'), '');
                            return t.isNotEmpty && !_phoneRe.hasMatch(t) ? l.importErrInvalid : null;
                          }),
                        ]),
                        row([field(_no, l.employeesFieldEmployeeNo, ltr: true), field(_title, l.employeesFieldJobTitle)]),
                        row([
                          pick(l.employeesColDepartment, _dept, [for (final d in departments) (d.id, pickName(lang, d.nameAr, d.nameEn))], (v) => setState(() => _dept = v)),
                          pick(l.employeesColBranch, _branch, [for (final b in branches) (b.id, pickName(lang, b.nameAr, b.nameEn))], (v) => setState(() => _branch = v)),
                        ]),
                        row([
                          pick(l.employeesColManager, _manager, [for (final p in people) (p.id, p.name(lang))], (v) => setState(() => _manager = v)),
                          pick(l.employeesColShift, _shift, [for (final s in shifts) (s.id, pickName(lang, s.nameAr, s.nameEn))], (v) => setState(() => _shift = v)),
                        ]),
                        row([
                          pick<WorkType>(l.employeesFieldWorkType, _type, [for (final t in WorkType.values) (t, t.label(l))], (v) => setState(() => _type = v ?? WorkType.office), allowNone: false),
                          InkWell(
                            onTap: () async {
                              final d = await showDatePicker(context: context, firstDate: DateTime(1990), lastDate: DateTime(2100), initialDate: _hired ?? DateTime.now());
                              if (d != null) setState(() => _hired = d);
                            },
                            child: InputDecorator(
                              decoration: InputDecoration(labelText: l.employeesFieldHiredAt),
                              child: Text(_hired == null ? '—' : Fmt.shortDate(_hired!, lang) + Fmt.digits(' ${_hired!.year}', lang)),
                            ),
                          ),
                        ]),
                        if (!_isNew)
                          row([
                            pick<EmployeeStatus>(l.employeesFieldStatus, _status, [
                              (EmployeeStatus.invited, l.employeesStatusInvited),
                              (EmployeeStatus.active, l.employeesStatusActive),
                              (EmployeeStatus.suspended, l.employeesStatusSuspended),
                              (EmployeeStatus.terminated, l.employeesStatusTerminated),
                            ], (v) => setState(() => _status = v ?? _status), allowNone: false),
                          ]),
                        if (_type == WorkType.hybrid) ...[
                          Text(l.employeesFieldHybridSchedule, style: HrType.label.copyWith(color: c.textSecondary)),
                          const SizedBox(height: HrSpace.s8),
                          Wrap(spacing: HrSpace.s8, runSpacing: HrSpace.s8, children: [
                            for (var d = 0; d < 7; d++)
                              if (!weekend.contains(d))
                                FilterChip(
                                  label: Text('${dowLabel(l, d)} · ${(_hybrid[dowKeys[d]] ?? 'office') == 'office' ? l.employeesHybridOffice : l.employeesHybridRemote}'),
                                  selected: (_hybrid[dowKeys[d]] ?? 'office') == 'remote',
                                  onSelected: (remote) => setState(() => _hybrid[dowKeys[d]] = remote ? 'remote' : 'office'),
                                ),
                          ]),
                          const SizedBox(height: HrSpace.s12),
                        ],
                        if (_type == WorkType.field || _type == WorkType.hybrid) ...[
                          Text(l.employeesFieldSites, style: HrType.label.copyWith(color: c.textSecondary)),
                          const SizedBox(height: HrSpace.s8),
                          Wrap(spacing: HrSpace.s8, runSpacing: HrSpace.s8, children: [
                            for (final s in sites.where((s) => s.kind != SiteKind.branch))
                              FilterChip(
                                label: Text(pickName(lang, s.nameAr, s.nameEn)),
                                selected: _sites.contains(s.id),
                                onSelected: (v) => setState(() => v ? _sites.add(s.id) : _sites.remove(s.id)),
                              ),
                          ]),
                        ],
                        if (_error != null) Padding(padding: const EdgeInsets.only(top: HrSpace.s12), child: Text(_error!, style: HrType.bodySmall.copyWith(color: c.absentText))),
                      ]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(HrSpace.s16),
                    child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                      TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonCancel)),
                      const SizedBox(width: HrSpace.s8),
                      HrPrimaryButton(label: l.commonSave, busy: _busy, onPressed: _save),
                    ]),
                  ),
                ]),
              ),
      ),
    );
  }
}
