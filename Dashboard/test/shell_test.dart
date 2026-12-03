import 'package:dashboard/app/preferences.dart';
import 'package:dashboard/app/shell/app_shell.dart';
import 'package:dashboard/app/shell/nav.dart';
import 'package:dashboard/features/auth/data/me_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

void main() {
  setUpAll(setUpTestEnv);

  Future<void> pumpShell(WidgetTester tester, Size size, {Locale locale = const Locale('ar')}) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await setViewSize(tester, size);
    await tester.pumpWidget(testApp(
      const AppShell(location: '/employees', child: Text('content')),
      locale: locale,
      size: size,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        meProvider.overrideWith((ref) async => const Me(nameAr: 'هالة رمضان', jobTitle: 'مديرة الموارد البشرية', tenantName: 'نايل تك')),
        navBadgesProvider.overrideWith((ref) async => {'employees': 168, 'leaves': 12}),
      ],
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('≥1200: full sidebar with labels, badges, company, user', (tester) async {
    await pumpShell(tester, const Size(1400, 900));
    expect(find.text('الموظفين'), findsOneWidget);
    expect(find.text('١٦٨'), findsOneWidget);
    expect(find.text('نايل تك'), findsOneWidget);
    expect(find.text('هالة رمضان'), findsOneWidget);
    expect(find.text('content'), findsOneWidget);
    // RTL: sidebar sits on the right (start side)
    final sidebarX = tester.getCenter(find.text('الموظفين')).dx;
    expect(sidebarX, greaterThan(1400 / 2));
  });

  testWidgets('800–1199: icon rail (labels as tooltips)', (tester) async {
    await pumpShell(tester, const Size(1000, 900));
    expect(find.text('الموظفين'), findsNothing);
    expect(find.byTooltip('الموظفين'), findsOneWidget);
  });

  testWidgets('<800: drawer', (tester) async {
    await pumpShell(tester, const Size(600, 900));
    expect(find.byType(Drawer), findsNothing);
    await tester.tap(find.byTooltip('Open navigation menu').evaluate().isEmpty ? find.byIcon(Icons.menu) : find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(find.text('الموظفين'), findsOneWidget);
  });

  testWidgets('English is LTR: sidebar on the left', (tester) async {
    await pumpShell(tester, const Size(1400, 900), locale: const Locale('en'));
    expect(tester.getCenter(find.text('Employees')).dx, lessThan(1400 / 2));
  });
}
