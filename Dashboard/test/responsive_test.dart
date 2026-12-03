import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'features/employees_test.dart' as employees;
import 'features/leaves_test.dart' as leaves;
import 'features/overview_test.dart' as overview;
import 'features/profile_test.dart' as profile;
import 'features/reports_test.dart' as reports;
import 'features/settings_sites_test.dart' as sites;
import 'features/super_admin_test.dart' as sa;
import 'helpers.dart';

/// Every main page renders without layout errors on phone (600) and tablet (1000) widths, in Arabic and English,
/// and with 1.3× text.
void main() {
  setUpAll(setUpTestEnv);

  final pages = <String, Widget Function(Locale)>{
    'overview': (l) => overview.overviewApp(locale: l),
    'employees': (l) => employees.employeesApp(locale: l).$1,
    'profile': (l) => profile.profileApp(locale: l),
    'leaves': (l) => leaves.leavesApp(leaves.FakeLeaveActions(), locale: l),
    'settings/sites': (l) => sites.sitesApp(locale: l),
    'reports': (l) => reports.reportsApp(const {'month': '2026-11'}, locale: l),
    'super admin': (l) => sa.saApp(locale: l).$1,
  };

  for (final width in [600.0, 1000.0]) {
    for (final locale in const [Locale('ar'), Locale('en')]) {
      for (final entry in pages.entries) {
        testWidgets('${entry.key} @${width.toInt()} ${locale.languageCode}', (tester) async {
          await setViewSize(tester, Size(width, 1800));
          await tester.pumpWidget(entry.value(locale));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        });
      }
    }
  }

  for (final entry in pages.entries) {
    testWidgets('${entry.key} with 1.3× text', (tester) async {
      await setViewSize(tester, const Size(1400, 2000));
      testTextScale = 1.3;
      addTearDown(() => testTextScale = 1);
      await tester.pumpWidget(entry.value(const Locale('ar')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
