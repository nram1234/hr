import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/settings/presentation/leave_policies_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';
import '../helpers.dart';

const _types = [
  LeaveType(id: 'a', tenantId: 't', code: 'annual', nameAr: 'سنوية', nameEn: 'Annual', requiresHrApproval: true, carryOverMax: 5, expiresAfterMonths: 3,
      accrual: {'per_year': 21, 'monthly': false, 'by_service_years': [{'years': 10, 'days': 30}]}),
  LeaveType(id: 's', tenantId: 't', code: 'sick', nameAr: 'مرضية', requiresAttachment: true, accrual: {'per_year': 15}),
  LeaveType(id: 'u', tenantId: 't', code: 'unpaid', nameAr: 'بدون مرتب', paid: false, tracksBalance: false),
];

Widget policiesApp({Locale locale = const Locale('ar')}) => testApp(
      const SingleChildScrollView(child: Padding(padding: EdgeInsets.all(24), child: LeavePoliciesTab())),
      locale: locale,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(hrSession)),
        leaveTypesProvider.overrideWith((ref) async => _types),
      ],
    );

void main() {
  setUpAll(setUpTestEnv);

  testWidgets('policies table + law note', (tester) async {
    await setViewSize(tester, const Size(1400, 1000));
    await tester.pumpWidget(policiesApp());
    await tester.pumpAndSettle();
    expect(find.textContaining('راجعها مع HR/القانوني'), findsOneWidget);
    expect(find.text('٢١'), findsOneWidget);
    expect(find.text('مدير مباشر ← موارد بشرية'), findsOneWidget);
    expect(find.text('محتاجة مرفق'), findsOneWidget);
    expect(find.text('حسب سنوات الخدمة'), findsOneWidget);
  });

  testWidgets('editing annual shows the service tier and carry-over', (tester) async {
    await setViewSize(tester, const Size(1400, 1100));
    await tester.pumpWidget(policiesApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('سنوية'));
    await tester.pumpAndSettle();
    final dialog = find.byType(AlertDialog);
    expect(find.descendant(of: dialog, matching: find.widgetWithText(TextField, '30')), findsOneWidget);
    expect(find.descendant(of: dialog, matching: find.widgetWithText(TextField, '5.0')), findsOneWidget);
    expect(tester.widget<TextField>(find.descendant(of: dialog, matching: find.widgetWithText(TextField, 'annual'))).enabled, isFalse);
  });

  testWidgets('new type validates the code', (tester) async {
    await setViewSize(tester, const Size(1400, 1100));
    await tester.pumpWidget(policiesApp(locale: const Locale('en')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+ Leave type'));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.byType(FilledButton)));
    await tester.pumpAndSettle();
    expect(find.textContaining('Required'), findsOneWidget);
  });
}
