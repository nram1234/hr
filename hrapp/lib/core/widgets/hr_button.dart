import 'package:flutter/material.dart';

import '../theme/theme.dart';

enum HrButtonKind {
  /// Coral fill + navy label — one per screen (check in, submit…).
  primary,

  /// Navy fill + white label.
  navy,

  /// Surface + strong border.
  secondary,

  /// Absent tint — reject / destructive.
  danger,
}

/// Full-width button from the foundations board: 52 high (primary) / 48 (others), radius 12.
class HrButton extends StatelessWidget {
  const HrButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = HrButtonKind.primary,
    this.icon,
    this.loading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final HrButtonKind kind;
  final IconData? icon;
  final bool loading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final (bg, fg, side) = switch (kind) {
      HrButtonKind.primary => (c.cta, c.onCta, BorderSide.none),
      HrButtonKind.navy => (c.sidebar, c.onSidebar, BorderSide.none),
      HrButtonKind.secondary => (c.bgSurface, c.textPrimary, BorderSide(color: c.borderStrong, width: 1.5)),
      HrButtonKind.danger => (c.absentBg, c.absentText, BorderSide.none),
    };
    final height = kind == HrButtonKind.primary ? HrSize.button : 48.0;
    final enabled = onPressed != null && !loading;
    final style = FilledButton.styleFrom(
      backgroundColor: bg,
      foregroundColor: fg,
      disabledBackgroundColor: c.bgSunken,
      disabledForegroundColor: c.textTertiary,
      minimumSize: Size(expand ? double.infinity : HrSize.touchTargetMin, height),
      padding: const EdgeInsetsDirectional.symmetric(horizontal: HrSpace.s20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(HrRadius.webControl), side: side),
      textStyle: HrType.bodyStrong.copyWith(
        fontSize: kind == HrButtonKind.primary ? 15 : 14,
        fontWeight: kind == HrButtonKind.secondary ? FontWeight.w500 : FontWeight.w600,
      ),
    );
    final child = loading
        ? SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2.5, color: fg))
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: HrSpace.s8)],
              Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
            ],
          );
    return Semantics(
      button: true,
      enabled: enabled,
      label: loading ? label : null,
      child: FilledButton(onPressed: enabled ? onPressed : null, style: style, child: child),
    );
  }
}
