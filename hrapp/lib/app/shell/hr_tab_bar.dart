import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/theme.dart';

class HrTab {
  const HrTab({required this.path, required this.icon, required this.label});

  final String path;
  final IconData icon;
  final String label;
}

/// Bottom navigation from `TabBar.dc.html`: surface + top border, 84 high, 12/500 labels,
/// active = navy (primary) with a 52×30 tint pill behind the icon; inactive = secondary text.
class HrTabBar extends StatelessWidget {
  const HrTabBar({super.key, required this.tabs, required this.currentIndex, required this.onTap});

  final List<HrTab> tabs;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Semantics(
      container: true,
      label: context.l10n.tabNav,
      child: Container(
        decoration: BoxDecoration(
          color: c.bgSurface,
          border: Border(top: BorderSide(color: c.border)),
        ),
        padding: EdgeInsetsDirectional.fromSTEB(10, 8, 10, bottom > 0 ? bottom : 22),
        child: Row(
          children: [
            for (final (i, t) in tabs.indexed)
              Expanded(
                child: _TabItem(tab: t, selected: i == currentIndex, onTap: () => onTap(i)),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({required this.tab, required this.selected, required this.onTap});

  final HrTab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final color = selected ? c.primary : c.textSecondary;
    return Semantics(
      selected: selected,
      button: true,
      label: tab.label,
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HrRadius.webControl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: HrSize.touchTargetMin),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 52,
                height: 30,
                decoration: BoxDecoration(
                  color: selected ? c.tint : Colors.transparent,
                  borderRadius: BorderRadius.circular(HrRadius.full),
                ),
                child: Icon(tab.icon, size: 22, color: color),
              ),
              const SizedBox(height: HrSpace.s4),
              Text(
                tab.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: HrType.caption.copyWith(color: color, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
