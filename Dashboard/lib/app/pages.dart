import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/l10n/l10n.dart';
import '../features/attendance/presentation/attendance_page.dart';
import '../features/common/coming_soon_page.dart';
import '../features/employees/data/employees_repository.dart';
import '../features/employees/presentation/employees_page.dart';
import '../features/employees/presentation/profile/employee_profile_page.dart';
import '../features/leaves/presentation/leaves_page.dart';
import '../features/overview/presentation/overview_page.dart';
import '../features/reports/presentation/reports_page.dart';
import '../features/settings/presentation/settings_page.dart';

/// Page builders; each feature task replaces its placeholder (D-09 … D-25).
abstract final class Pages {
  static Widget _soon(String Function(AppLocalizations) t) => Builder(builder: (c) => ComingSoonPage(title: t(c.l10n)));

  static Widget overview(GoRouterState s) =>
      OverviewPage(branchId: s.uri.queryParameters['branch'], departmentId: s.uri.queryParameters['dept']);
  static Widget employees(GoRouterState s) => EmployeesPage(query: EmployeeQuery.fromUri(s.uri.queryParameters));
  static Widget employeeProfile(GoRouterState s) =>
      EmployeeProfilePage(employeeId: s.pathParameters['id']!, tab: s.uri.queryParameters['tab'] ?? 'overview');
  static Widget attendance(GoRouterState s) =>
      AttendancePage(tab: s.uri.queryParameters['tab'] ?? 'live', siteId: s.uri.queryParameters['site']);
  static Widget leaves(GoRouterState s) => LeavesPage(tab: s.uri.queryParameters['tab'] ?? 'requests');
  static Widget reports(GoRouterState s) => ReportsPage(params: s.uri.queryParameters);
  static Widget settings(GoRouterState s) =>
      SettingsPage(tab: s.uri.queryParameters['tab'] ?? 'sites', siteId: s.uri.queryParameters['site']);
  static Widget saTenants(GoRouterState s) => _soon((l) => l.saTenantsTitle);
  static Widget saTenant(GoRouterState s) => _soon((l) => l.saTenantsTitle);
}
