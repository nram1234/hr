import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Surface card used for every dashboard section (radius webCard, border, padding).
class HrCard extends StatelessWidget {
  const HrCard({super.key, required this.child, this.padding = const EdgeInsets.all(HrSpace.s16), this.title, this.trailing});

  final Widget child;
  final EdgeInsetsGeometry padding;
  final String? title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Container(
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: BorderRadius.circular(HrRadius.webCard),
        border: Border.all(color: c.border),
      ),
      padding: padding,
      child: title == null
          ? child
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(title!, style: HrType.titleSmall.copyWith(color: c.textPrimary))),
                    ?trailing,
                  ],
                ),
                const SizedBox(height: HrSpace.s12),
                Flexible(child: child),
              ],
            ),
    );
  }
}

/// Page header: title + subtitle on the start side, actions wrap on the end side.
class HrPageHeader extends StatelessWidget {
  const HrPageHeader({super.key, required this.title, this.subtitle, this.actions = const []});

  final String title;
  final String? subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Wrap(
      spacing: HrSpace.s16,
      runSpacing: HrSpace.s12,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(header: true, child: Text(title, style: HrType.titleLarge.copyWith(color: c.textPrimary))),
            if (subtitle != null) Text(subtitle!, style: HrType.bodySmall.copyWith(color: c.textSecondary)),
          ],
        ),
        if (actions.isNotEmpty) Wrap(spacing: HrSpace.s8, runSpacing: HrSpace.s8, children: actions),
      ],
    );
  }
}

/// KPI tile: dot + label, big number, hint (Overview, Tenants).
class HrKpiTile extends StatelessWidget {
  const HrKpiTile({super.key, required this.label, required this.value, this.hint, this.dot, this.hintColor, this.onTap});

  final String label;
  final String value;
  final String? hint;
  final Color? dot;
  final Color? hintColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final tile = Container(
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: BorderRadius.circular(HrRadius.webTile),
        border: Border.all(color: c.border),
      ),
      padding: const EdgeInsets.all(HrSpace.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              if (dot != null) ...[HrDot(color: dot!), const SizedBox(width: 6)],
              Flexible(child: Text(label, style: HrType.label.copyWith(color: c.textSecondary), overflow: TextOverflow.ellipsis)),
            ],
          ),
          const SizedBox(height: HrSpace.s4),
          Text(value, style: HrType.displayStat.copyWith(color: c.textPrimary)),
          if (hint != null)
            Text(hint!, style: HrType.caption.copyWith(color: hintColor ?? c.textSecondary), overflow: TextOverflow.ellipsis),
        ],
      ),
    );
    return Semantics(
      label: '$label: $value${hint == null ? '' : ', $hint'}',
      button: onTap != null,
      excludeSemantics: true,
      child: onTap == null
          ? tile
          : InkWell(borderRadius: BorderRadius.circular(HrRadius.webTile), onTap: onTap, child: tile),
    );
  }
}

class HrDot extends StatelessWidget {
  const HrDot({super.key, required this.color, this.size = 8});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) =>
      Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}
