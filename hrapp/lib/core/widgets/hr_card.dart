import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// White (surface) card with a hairline border, radius 16. [HrCard.hero] = navy hero card
/// (Home zone card, Leaves annual balance, receipt header) — text on it uses `onSidebar`.
class HrCard extends StatelessWidget {
  const HrCard({super.key, required this.child, this.padding = const EdgeInsets.all(HrSpace.s16), this.onTap})
    : hero = false;

  const HrCard.hero({super.key, required this.child, this.padding = const EdgeInsets.all(HrSpace.s20), this.onTap})
    : hero = true;

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool hero;

  static const radius = HrRadius.webTile; // 16 — v2.1 cards

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: hero ? BorderSide.none : BorderSide(color: c.border),
    );
    final content = Padding(padding: padding, child: child);
    return Material(
      color: hero ? c.sidebar : c.bgSurface,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: hero ? c.onSidebar : c.textPrimary),
        child: onTap == null ? content : InkWell(onTap: onTap, child: content),
      ),
    );
  }
}
