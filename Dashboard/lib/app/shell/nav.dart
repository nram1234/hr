import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/l10n.dart';
import '../../core/supabase/supabase.dart';
import '../../features/auth/presentation/session_provider.dart';
import '../routes.dart';

class NavItem {
  const NavItem(this.route, this.icon, this.label, {this.badgeKey, this.soon = false});
  final String route;
  final IconData icon;
  final String Function(AppLocalizations) label;
  final String? badgeKey;
  final bool soon;
}

final hrNav = <NavItem>[
  NavItem(Routes.overview, Icons.space_dashboard_outlined, (l) => l.navOverview),
  NavItem(Routes.employees, Icons.groups_outlined, (l) => l.navEmployees, badgeKey: 'employees'),
  NavItem(Routes.attendance, Icons.location_on_outlined, (l) => l.navAttendance),
  NavItem(Routes.leaves, Icons.event_available_outlined, (l) => l.navLeaves, badgeKey: 'leaves'),
  NavItem(Routes.projects, Icons.timer_outlined, (l) => l.navProjects, soon: true),
  NavItem(Routes.evaluations, Icons.star_outline, (l) => l.navEvaluations, soon: true),
  NavItem(Routes.reports, Icons.bar_chart_outlined, (l) => l.navReports),
  NavItem(Routes.settings, Icons.settings_outlined, (l) => l.navSettings),
];

final saNav = <NavItem>[
  NavItem(Routes.saTenants, Icons.apartment_outlined, (l) => l.navTenants, badgeKey: 'tenants'),
  NavItem(Routes.saPlans, Icons.workspace_premium_outlined, (l) => l.navPlans, soon: true),
  NavItem(Routes.saUsage, Icons.insights_outlined, (l) => l.navUsage, soon: true),
  NavItem(Routes.saSupport, Icons.support_agent_outlined, (l) => l.navSupport, soon: true),
];

/// Small counters next to nav items (employees, pending leaves, active tenants).
final navBadgesProvider = FutureProvider<Map<String, int>>((ref) async {
  final session = ref.watch(sessionProvider);
  if (session == null) return const {};
  final db = ref.watch(supabaseProvider);
  if (session.platformAdmin && session.tenantId == null) {
    final res = await db.rpc<dynamic>('sa_list_tenants');
    final kpis = ((res as Map)['kpis'] as Map).cast<String, dynamic>();
    return {'tenants': (kpis['active'] as num).toInt()};
  }
  final employees = await db.from('employees').select('id').inFilter('status', ['active', 'invited']).count();
  final pending = ((await db.rpc<dynamic>('pending_approvals')) as Map).cast<String, dynamic>();
  return {'employees': employees.count, 'leaves': (pending['leaves'] as num?)?.toInt() ?? 0};
});
