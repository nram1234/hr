import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/theme.dart';
import '../../core/widgets/widgets.dart';
import '../../features/auth/data/auth_repository.dart';
import '../../features/auth/data/me_repository.dart';
import '../preferences.dart';
import 'nav.dart';

/// Sidebar from the design: logo + company, nav with badges, user card (language, theme, sign out).
/// [compact] = icon rail for 800–1199 px.
class Sidebar extends ConsumerWidget {
  const Sidebar({super.key, required this.items, required this.location, this.compact = false, this.superAdmin = false});

  final List<NavItem> items;
  final String location;
  final bool compact;
  final bool superAdmin;

  bool _active(NavItem it) => it.route == '/' ? location == '/' : location.startsWith(it.route);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.hr;
    final l = context.l10n;
    final lang = context.lang;
    final me = ref.watch(meProvider).value;
    final badges = ref.watch(navBadgesProvider).value ?? const {};
    final company = superAdmin ? l.navSaPanel : ((lang == 'en' ? me?.tenantNameEn : null) ?? me?.tenantName ?? '');

    return Semantics(
      container: true,
      label: l.navMainMenu,
      child: Container(
        width: compact ? 76 : HrSize.webSidebar,
        decoration: BoxDecoration(
          color: c.bgSurface,
          border: BorderDirectional(end: BorderSide(color: c.border)),
        ),
        padding: EdgeInsets.symmetric(horizontal: compact ? HrSpace.s12 : HrSpace.s16, vertical: HrSpace.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: compact ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(color: c.primary, borderRadius: BorderRadius.circular(11)),
                  child: Icon(Icons.check_circle_outline, color: c.onPrimary, size: 20),
                ),
                if (!compact) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.appName, style: HrType.bodyStrong.copyWith(color: c.textPrimary)),
                        Text(company, style: HrType.caption.copyWith(color: c.textSecondary), overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: HrSpace.s20),
            Expanded(
              child: ListView(
                children: [
                  for (final it in items) _NavTile(item: it, active: _active(it), compact: compact, badge: badges[it.badgeKey]),
                ],
              ),
            ),
            _UserCard(compact: compact, name: (lang == 'en' ? me?.nameEn : null) ?? me?.nameAr ?? '', subtitle: superAdmin ? l.navProductTeam : (me?.jobTitle ?? '')),
          ],
        ),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({required this.item, required this.active, required this.compact, this.badge});
  final NavItem item;
  final bool active;
  final bool compact;
  final int? badge;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    final label = item.label(l);
    final fg = active ? c.primary : c.textSecondary;
    final tile = Material(
      color: active ? c.tint : Colors.transparent,
      borderRadius: BorderRadius.circular(HrRadius.webControl),
      child: InkWell(
        borderRadius: BorderRadius.circular(HrRadius.webControl),
        onTap: () => context.go(item.route),
        child: SizedBox(
          height: HrSize.touchTargetMin,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: HrSpace.s12),
            child: Row(
              mainAxisAlignment: compact ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                Icon(item.icon, size: 20, color: fg),
                if (!compact) ...[
                  const SizedBox(width: HrSpace.s12),
                  Expanded(
                    child: Text(
                      label,
                      style: HrType.bodySmall.copyWith(color: active ? c.primary : c.textPrimary, fontWeight: active ? FontWeight.w500 : FontWeight.w400),
                    ),
                  ),
                  if (item.soon)
                    Text(l.navComingSoon, style: HrType.caption.copyWith(color: c.textTertiary))
                  else if (badge != null)
                    Text(Fmt.number(badge!, context.lang), style: HrType.caption.copyWith(color: c.textSecondary, fontWeight: FontWeight.w500)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: HrSpace.s4),
      child: Semantics(
        selected: active,
        link: true,
        label: label,
        excludeSemantics: compact,
        child: compact ? Tooltip(message: label, child: tile) : tile,
      ),
    );
  }
}

class _UserCard extends ConsumerWidget {
  const _UserCard({required this.compact, required this.name, required this.subtitle});
  final bool compact;
  final String name;
  final String subtitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.hr;
    final l = context.l10n;
    final menu = MenuAnchor(
      menuChildren: [
        MenuItemButton(
          leadingIcon: const Icon(Icons.translate, size: 18),
          onPressed: () => ref.read(localeProvider.notifier).toggle(),
          child: Text(l.commonLanguageToggle),
        ),
        SubmenuButton(
          leadingIcon: const Icon(Icons.contrast, size: 18),
          menuChildren: [
            for (final (mode, label) in [(ThemeMode.system, l.commonThemeSystem), (ThemeMode.light, l.commonThemeLight), (ThemeMode.dark, l.commonThemeDark)])
              MenuItemButton(onPressed: () => ref.read(themeModeProvider.notifier).set(mode), child: Text(label)),
          ],
          child: Text(l.commonTheme),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.logout, size: 18),
          onPressed: () => ref.read(authRepositoryProvider).signOut(),
          child: Text(l.commonSignOut),
        ),
      ],
      builder: (context, controller, _) => InkWell(
        borderRadius: BorderRadius.circular(HrRadius.webControl),
        onTap: () => controller.isOpen ? controller.close() : controller.open(),
        child: Container(
          padding: EdgeInsets.all(compact ? HrSpace.s4 : HrSpace.s8),
          decoration: BoxDecoration(color: c.bgApp, borderRadius: BorderRadius.circular(HrRadius.webControl)),
          child: Row(
            mainAxisAlignment: compact ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              HrAvatar(name: name.isEmpty ? '?' : name, size: 36),
              if (!compact) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: HrType.label.copyWith(color: c.textPrimary), overflow: TextOverflow.ellipsis),
                      Text(subtitle, style: HrType.caption.copyWith(color: c.textSecondary), overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                Icon(Icons.more_vert, size: 18, color: c.textSecondary),
              ],
            ],
          ),
        ),
      ),
    );
    return Semantics(button: true, label: '$name · ${l.commonSignOut}', child: menu);
  }
}
