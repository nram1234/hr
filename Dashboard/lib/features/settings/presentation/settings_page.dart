import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import 'settings_tabs.dart';
import 'sites_editor.dart';

/// الإعدادات (design: Settings.dc.html). ?tab=sites|shifts|leave_policies|criteria|roles|anti_cheat|audit|company
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key, this.tab = 'sites', this.siteId});
  final String tab;
  final String? siteId;

  static const tabs = ['sites', 'shifts', 'leave_policies', 'criteria', 'roles', 'anti_cheat', 'audit', 'company'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final tenant = ref.watch(tenantProvider).value;
    final index = tabs.indexOf(tab).clamp(0, tabs.length - 1);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      HrPageHeader(title: l.settingsTitle, subtitle: tenant == null ? null : l.settingsSubtitle(pickName(context.lang, tenant.name, tenant.nameEn))),
      const SizedBox(height: HrSpace.s16),
      HrTabs(
        labels: [l.settingsTabSites, l.settingsTabShifts, l.settingsTabLeavePolicies, l.settingsTabCriteria, l.settingsTabRoles, l.settingsTabAntiCheat, l.settingsTabAudit, l.settingsTabCompany],
        index: index,
        onChanged: (i) => context.go(Uri(path: Routes.settings, queryParameters: i == 0 ? null : {'tab': tabs[i]}).toString()),
      ),
      const SizedBox(height: HrSpace.s20),
      switch (tabs[index]) {
        'shifts' => const ShiftsTab(),
        'leave_policies' => const LeavePoliciesTab(),
        'roles' => const RolesTab(),
        'anti_cheat' => const AntiCheatTab(),
        'company' => const CompanyTab(),
        'criteria' || 'audit' => HrCard(child: HrEmpty(message: l.reportsPhase2, icon: Icons.schedule)),
        _ => SitesEditor(siteId: siteId),
      },
    ]);
  }
}
