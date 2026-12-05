import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Labelled input from the Login board: 13/500 label above, 52-high field, radius 12, 1px border
/// (2px primary when focused), optional leading icon and trailing widget.
class HrField extends StatelessWidget {
  const HrField({
    super.key,
    required this.label,
    this.controller,
    this.icon,
    this.trailing,
    this.obscure = false,
    this.ltr = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.none,
    this.validator,
    this.onSubmitted,
    this.enabled = true,
  });

  final String label;
  final TextEditingController? controller;
  final IconData? icon;
  final Widget? trailing;
  final bool obscure;

  /// Codes, emails, phones, passwords are typed left-to-right even in Arabic.
  final bool ltr;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    OutlineInputBorder border(Color color, [double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(HrRadius.webControl),
      borderSide: BorderSide(color: color, width: w),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: HrType.label.copyWith(color: c.textSecondary)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          enabled: enabled,
          obscureText: obscure,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          textCapitalization: textCapitalization,
          autocorrect: false,
          enableSuggestions: !obscure && !ltr,
          validator: validator,
          onFieldSubmitted: onSubmitted,
          textDirection: ltr ? TextDirection.ltr : null,
          textAlign: ltr && Directionality.of(context) == TextDirection.rtl ? TextAlign.right : TextAlign.start,
          style: HrType.body.copyWith(color: c.textPrimary),
          decoration: InputDecoration(
            isDense: true,
            constraints: const BoxConstraints(minHeight: HrSize.input),
            contentPadding: const EdgeInsetsDirectional.symmetric(horizontal: HrSpace.s16, vertical: 15),
            prefixIcon: icon == null ? null : Icon(icon, size: 20, color: c.textTertiary),
            suffixIcon: trailing,
            filled: true,
            fillColor: c.bgSurface,
            enabledBorder: border(c.border),
            focusedBorder: border(c.primary, 2),
            errorBorder: border(c.absent, 1.5),
            focusedErrorBorder: border(c.absent, 2),
            disabledBorder: border(c.border),
            errorStyle: HrType.caption.copyWith(color: c.absentText),
            errorMaxLines: 3,
          ),
        ),
      ],
    );
  }
}
