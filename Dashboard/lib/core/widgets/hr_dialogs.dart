import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'hr_controls.dart';

/// Confirmation for destructive/sensitive actions. Returns null if cancelled, else the (optional) note.
Future<String?> showHrConfirm(
  BuildContext context, {
  required String title,
  String? body,
  required String confirmLabel,
  bool destructive = false,
  bool withNote = false,
  String? noteLabel,
  bool noteRequired = false,
}) {
  final note = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (context) {
      final c = context.hr;
      final l = context.l10n;
      return StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(title, style: HrType.titleSmall.copyWith(color: c.textPrimary)),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420, minWidth: 320),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (body != null) Text(body, style: HrType.body.copyWith(color: c.textSecondary)),
                if (withNote) ...[
                  const SizedBox(height: HrSpace.s12),
                  TextField(
                    controller: note,
                    maxLines: 3,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(labelText: noteLabel ?? l.commonNote),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonCancel)),
            FilledButton(
              style: hrPrimaryStyle(context).copyWith(
                backgroundColor: destructive ? WidgetStatePropertyAll(c.absent) : null,
              ),
              onPressed: noteRequired && note.text.trim().isEmpty ? null : () => Navigator.pop(context, note.text.trim()),
              child: Text(confirmLabel),
            ),
          ],
        ),
      );
    },
  );
}
