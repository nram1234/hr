import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// List row (Notifications / Approvals): 40×40 icon tile, title 14/500, subtitle 13 secondary,
/// optional trailing widget; surface card with border, radius 12. [highlighted] = unread tint.
class HrListRow extends StatelessWidget {
  const HrListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.tone,
    this.trailing,
    this.onTap,
    this.highlighted = false,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;

  /// Icon tile colours: `(bg, fg)`; defaults to brand tint.
  final ({Color bg, Color fg})? tone;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final t = tone ?? (bg: c.tint, fg: c.primary);
    return Material(
      color: highlighted ? c.tint : c.bgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HrRadius.webControl),
        side: BorderSide(color: c.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: HrSize.touchTargetMin),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: HrSpace.s12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (icon != null) ...[
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: t.bg, borderRadius: BorderRadius.circular(HrRadius.webControl)),
                    child: Icon(icon, size: 20, color: t.fg),
                  ),
                  const SizedBox(width: HrSpace.s12),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: HrType.bodyStrong.copyWith(fontSize: 14, color: c.textPrimary)),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(subtitle!, style: HrType.bodySmall.copyWith(color: c.textSecondary)),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) ...[const SizedBox(width: HrSpace.s8), trailing!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
