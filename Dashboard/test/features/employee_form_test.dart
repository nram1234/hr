import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/employees/presentation/employee_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';
import '../helpers.dart';

Widget formApp({Locale locale = const Locale('ar')}) => testApp(
      const EmployeeFormDialog(),
      locale: locale,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(hrSession)),
        departmentsProvider.overrideWith((ref) async => const [Department(id: 'd1', tenantId: 't', nameAr: 'الموبايل')]),
        branchesProvider.overrideWith((ref) async => const [Branch(id: 'b1', tenantId: 't', nameAr: 'المقر')]),
        shiftsProvider.overrideWith((ref) async => const [Shift(id: 's1', tenantId: 't', nameAr: 'صباحي')]),
        sitesProvider.overrideWith((ref) async => const [Site(id: 'x1', tenantId: 't', nameAr: 'رُكن ماركت', kind: SiteKind.client, lat: 30, lng: 31)]),
        directoryProvider.overrideWith((ref) async => const [DirectoryEntry(id: 'm1', tenantId: 't', fullNameAr: 'محمد علي')]),
        tenantProvider.overrideWith((ref) async => const Tenant(id: 't', name: 'نايل تك', code: 'NILE-TECH')),
      ],
    );

void main() {
  setUpAll(setUpTestEnv);

  testWidgets('name required; email or phone required; invalid email', (tester) async {
    await setViewSize(tester, const Size(1200, 1000));
    await tester.pumpWidget(formApp());
    await tester.pumpAndSettle();
    expect(find.text('موظف جديد'), findsOneWidget);
    await tester.tap(find.text('حفظ التغييرات'));
    await tester.pumpAndSettle();
    expect(find.text('مطلوب'), findsOneWidget);
    expect(find.text('لازم إيميل أو موبايل'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).at(2), 'not-an-email');
    await tester.tap(find.text('حفظ التغييرات'));
    await tester.pumpAndSettle();
    expect(find.text('الإيميل مش صحيح'), findsOneWidget);
  });

  testWidgets('hybrid shows working days (no Fri/Sat); field shows client sites', (tester) async {
    await setViewSize(tester, const Size(1200, 1000));
    await tester.pumpWidget(formApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('مكتبي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('هجين').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('الأحد · مكتب'), findsOneWidget);
    expect(find.textContaining('الجمعة'), findsNothing);
    await tester.tap(find.textContaining('الثلاثاء · مكتب'));
    await tester.pumpAndSettle();
    expect(find.textContaining('الثلاثاء · بيت'), findsOneWidget);
    expect(find.text('رُكن ماركت'), findsOneWidget);
  });

  testWidgets('English form', (tester) async {
    await setViewSize(tester, const Size(1200, 1000));
    await tester.pumpWidget(formApp(locale: const Locale('en')));
    await tester.pumpAndSettle();
    expect(find.text('New employee'), findsOneWidget);
    expect(find.text('Name (Arabic)'), findsOneWidget);
  });
}
