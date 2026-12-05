import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/theme.dart';
import '../../features/auth/presentation/device_approval.dart';
import '../../features/auth/presentation/session_provider.dart';
import '../routes.dart';
import 'hr_tab_bar.dart';

/// Tabs for the current user. Employees: Home · Attendance · Leaves · Profile (Projects returns in Phase 2).
/// Managers (team_lead / project_manager / hr / company_admin): "فريقي" (team today → approvals) takes
/// the Projects slot from the design's 5-tab bar.
List<HrTab> tabsFor(BuildContext context, {required bool manager}) {
  final l = context.l10n;
  return [
    HrTab(path: Routes.home, icon: Icons.home_outlined, label: l.tabHome),
    HrTab(path: Routes.attendance, icon: Icons.schedule_outlined, label: l.tabAttendance),
    HrTab(path: Routes.leaves, icon: Icons.calendar_month_outlined, label: l.tabLeaves),
    if (manager) HrTab(path: Routes.team, icon: Icons.groups_outlined, label: l.tabTeam),
    HrTab(path: Routes.profile, icon: Icons.person_outline, label: l.tabProfile),
  ];
}

/// Rebuilds when the session changes, so a role change from a token refresh updates the tabs.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final manager = ref.watch(sessionProvider.select((s) => s?.isManager ?? false));
    final tabs = tabsFor(context, manager: manager);
    final index = tabs.indexWhere((t) => t.path == location);
    final devicePending = ref.watch(deviceApprovalPendingProvider);
    return Scaffold(
      body: devicePending
          ? Column(
              children: [
                const SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(HrSpace.screen, HrSpace.s8, HrSpace.screen, 0),
                    child: DeviceApprovalBanner(),
                  ),
                ),
                Expanded(
                  child: MediaQuery.removePadding(context: context, removeTop: true, child: child),
                ),
              ],
            )
          : child,
      bottomNavigationBar: HrTabBar(
        tabs: tabs,
        currentIndex: index < 0 ? 0 : index,
        onTap: (i) => context.go(tabs[i].path),
      ),
    );
  }
}
