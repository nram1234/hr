import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/reference_data.dart';
import '../../../core/export/xlsx.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/employees_repository.dart';
import '../domain/import_parser.dart';
import 'employee_actions.dart';

/// Import employees: template → upload → server validation (dry run) → commit → invites.
class ImportDialog extends ConsumerStatefulWidget {
  const ImportDialog({super.key, this.pickFile});

  /// Test hook (defaults to the browser file picker).
  final Future<(String, List<int>)?> Function()? pickFile;

  @override
  ConsumerState<ImportDialog> createState() => _ImportDialogState();
}

class _ImportDialogState extends ConsumerState<ImportDialog> {
  String? _fileName;
  List<Map<String, String>> _rows = const [];
  List<String> _unknown = const [];
  ImportCheck? _check;
  List<String>? _inserted;
  bool _busy = false;
  String? _error;

  Future<(String, List<int>)?> _pick() async {
    final files = await FilePicker.pickFiles(type: FileType.custom, allowedExtensions: ['xlsx']);
    if (files.isEmpty) return null;
    final f = files.single;
    return (f.name, (await f.readAsBytes()).toList());
  }

  Future<void> _upload() async {
    final l = context.l10n;
    final picked = await (widget.pickFile ?? _pick)();
    if (picked == null) return;
    setState(() {
      _busy = true;
      _error = null;
      _check = null;
      _inserted = null;
    });
    try {
      final parsed = parseImport(picked.$2);
      _fileName = picked.$1;
      _rows = parsed.rows;
      _unknown = parsed.unknownHeaders;
      final res = await ref.read(supabaseProvider).rpc<dynamic>('import_employees', params: {'p_rows': _rows, 'p_dry_run': true});
      _check = ImportCheck.fromJson((res as Map).cast<String, dynamic>());
    } catch (e) {
      _error = l.commonErrorBody;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _commit() async {
    final l = context.l10n;
    setState(() => _busy = true);
    try {
      final res = await ref.read(supabaseProvider).rpc<dynamic>('import_employees', params: {'p_rows': _rows, 'p_dry_run': false});
      final inserted = ((res as Map)['inserted'] as List).map((e) => (e as Map)['employee_id'] as String).toList();
      ref.invalidate(employeePageProvider);
      ref.invalidate(directoryProvider);
      setState(() => _inserted = inserted);
    } catch (e) {
      setState(() => _error = l.importFixErrors);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _errText(AppLocalizations l, ImportError e) {
    final field = importColumns.where((c) => c.$1 == e.field).map((c) => context.isArabic ? c.$2 : c.$3).firstOrNull ?? e.field;
    final code = switch (e.code) {
      'required' => l.importErrRequired,
      'email_or_phone_required' => l.importErrEmailOrPhone,
      'duplicate' => l.importErrDuplicate,
      'not_found' => l.importErrNotFound,
      _ => l.importErrInvalid,
    };
    return '${l.importRow(Fmt.number(e.row, context.lang))} · $field: $code${e.value == null ? '' : ' (${e.value})'}';
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final check = _check;
    Widget step(String n, String title, Widget child) => Padding(
          padding: const EdgeInsets.only(bottom: HrSpace.s16),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            CircleAvatar(radius: 14, backgroundColor: c.tint, child: Text(Fmt.digits(n, lang), style: HrType.label.copyWith(color: c.primary))),
            const SizedBox(width: HrSpace.s12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: HrType.bodyStrong.copyWith(color: c.textPrimary)),
              const SizedBox(height: HrSpace.s8),
              child,
            ])),
          ]),
        );

    return Dialog(
      insetPadding: const EdgeInsets.all(HrSpace.s24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640, maxHeight: 720),
        child: Padding(
          padding: const EdgeInsets.all(HrSpace.s24),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l.importTitle, style: HrType.titleMedium.copyWith(color: c.textPrimary)),
            const SizedBox(height: HrSpace.s20),
            Flexible(
              child: SingleChildScrollView(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  step('1', l.importStep1, Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: HrControlButton(
                      label: l.importDownloadTemplate,
                      icon: Icons.download_outlined,
                      onPressed: () => buildXlsx({l.employeesTitle: importTemplate(arabic: context.isArabic)}, rtl: context.isArabic, downloadName: 'employees-template.xlsx'),
                    ),
                  )),
                  step('2', l.importStep2, Row(children: [
                    HrControlButton(label: l.importPickFile, icon: Icons.upload_file_outlined, onPressed: _busy ? null : _upload),
                    const SizedBox(width: HrSpace.s12),
                    if (_fileName != null) Flexible(child: Text('$_fileName · ${l.importRows(Fmt.number(_rows.length, lang))}', style: HrType.bodySmall.copyWith(color: c.textSecondary))),
                  ])),
                  step('3', l.importStep3, _busy
                      ? const HrSkeleton(lines: 2)
                      : _inserted != null
                          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(l.importDone(Fmt.number(_inserted!.length, lang)), style: HrType.body.copyWith(color: c.presentText)),
                              const SizedBox(height: HrSpace.s8),
                              HrPrimaryButton(label: l.importSendInvites, icon: Icons.mail_outline, onPressed: () => sendInvites(context, ref, _inserted!)),
                            ])
                          : check == null
                              ? Text(_error ?? '—', style: HrType.bodySmall.copyWith(color: _error == null ? c.textTertiary : c.absentText))
                              : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                                  Wrap(spacing: HrSpace.s8, children: [
                                    HrStatusChip(label: l.importRows(Fmt.number(check.total, lang)), tone: HrTone.neutral),
                                    HrStatusChip(label: l.importValid(Fmt.number(check.valid, lang)), tone: HrTone.ok),
                                    if (check.errors.isNotEmpty) HrStatusChip(label: l.importErrors(Fmt.number(check.errors.length, lang)), tone: HrTone.absent),
                                  ]),
                                  if (_unknown.isNotEmpty) Padding(
                                    padding: const EdgeInsets.only(top: HrSpace.s8),
                                    child: Text('${l.importErrNotFound}: ${_unknown.join('، ')}', style: HrType.caption.copyWith(color: c.delayText)),
                                  ),
                                  const SizedBox(height: HrSpace.s8),
                                  for (final e in check.errors.take(50))
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: HrSpace.s4),
                                      child: Text(_errText(l, e), style: HrType.bodySmall.copyWith(color: c.absentText)),
                                    ),
                                  if (check.errors.isNotEmpty) Text(l.importFixErrors, style: HrType.caption.copyWith(color: c.textSecondary)),
                                  if (_error != null) Text(_error!, style: HrType.bodySmall.copyWith(color: c.absentText)),
                                ])),
                ]),
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonClose)),
              const SizedBox(width: HrSpace.s8),
              if (_inserted == null)
                HrPrimaryButton(
                  label: l.importCommit(Fmt.number(check?.valid ?? 0, lang)),
                  busy: _busy,
                  onPressed: check != null && check.ok && check.total > 0 ? _commit : null,
                ),
            ]),
          ]),
        ),
      ),
    );
  }
}
