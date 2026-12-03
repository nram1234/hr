import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/domain/session.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/settings/presentation/admin_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';
import '../helpers.dart';

const hrOnly = AppSession(userId: 'u-hr2', email: 'hr2@x.test', tenantId: 't1', employeeId: 'e-hr2', roles: {AppRole.employee, AppRole.hr});

Widget adminApp(Widget tab, {AppSession session = hrSession, Locale locale = const Locale('ar')}) => testApp(
      SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: tab)),
      locale: locale,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(session)),
        roleRowsProvider.overrideWith((ref) async => const [
              RoleRow(employeeId: 'e1', nameAr: 'محمد علي', userId: 'u-m', roles: {AppRole.teamLead, AppRole.projectManager}),
              RoleRow(employeeId: 'e2', nameAr: 'موظف مدعو'),
              RoleRow(employeeId: 'e-hr', nameAr: 'هالة رمضان', userId: 'u-hr', roles: {AppRole.hr, AppRole.companyAdmin}),
            ]),
        tenantProvider.overrideWith((ref) async => const Tenant(
              id: 't1', name: 'نايل تك', nameEn: 'Nile Tech', code: 'NILE-TECH',
              settings: {'grace_minutes': 15, 'offline_window_hours': 12, 'location_retention_days': 90, 'geofence': {'radius_m': 100, 'accuracy_limit_m': 50, 'out_of_zone_policy': 'exception'}},
            )),
      ],
    );

void main() {
  setUpAll(setUpTestEnv);

  testWidgets('roles matrix: company admin edits, invited users and own admin role locked', (tester) async {
    await setViewSize(tester, const Size(1400, 900));
    await tester.pumpWidget(adminApp(const RolesTab()));
    await tester.pumpAndSettle();
    Checkbox box(String label) => tester.widget<Checkbox>(find.byWidgetPredicate((w) => w is Checkbox && w.semanticLabel == label));
    expect(box('محمد علي · مدير مباشر').value, isTrue);
    expect(box('محمد علي · إدارة عليا').onChanged, isNotNull);
    expect(box('موظف مدعو · موارد بشرية').onChanged, isNull);
    expect(box('هالة رمضان · مسؤول الشركة').onChanged, isNull); // can't remove own admin role
  });

  testWidgets('HR (not company admin) sees roles read-only', (tester) async {
    await setViewSize(tester, const Size(1400, 900));
    await tester.pumpWidget(adminApp(const RolesTab(), session: hrOnly));
    await tester.pumpAndSettle();
    expect(find.text('التعديل هنا لمسؤول الشركة بس.'), findsOneWidget);
    expect(tester.widgetList<Checkbox>(find.byType(Checkbox)).every((c) => c.onChanged == null), isTrue);
  });

  testWidgets('anti-cheat shows tenant defaults', (tester) async {
    await setViewSize(tester, const Size(1400, 1000));
    await tester.pumpWidget(adminApp(const AntiCheatTab()));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '50'), findsOneWidget);
    expect(find.widgetWithText(TextField, '90'), findsOneWidget);
    expect(find.textContaining('Mock'), findsOneWidget);
  });

  testWidgets('company profile (English) with weekend chips', (tester) async {
    await setViewSize(tester, const Size(1400, 1000));
    await tester.pumpWidget(adminApp(const CompanyTab(), locale: const Locale('en')));
    await tester.pumpAndSettle();
    expect(find.text('NILE-TECH'), findsOneWidget);
    expect(tester.widget<FilterChip>(find.widgetWithText(FilterChip, 'Friday')).selected, isTrue);
    expect(tester.widget<FilterChip>(find.widgetWithText(FilterChip, 'Sunday')).selected, isFalse);
  });
}
