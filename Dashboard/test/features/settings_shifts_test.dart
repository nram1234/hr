import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/settings/presentation/shifts_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';
import '../helpers.dart';

const _shifts = [
  Shift(id: 's1', tenantId: 't', nameAr: 'صباحي ٩–٥', nameEn: 'Morning 9–5', startTime: '09:00:00', endTime: '17:00:00', graceMinutes: 15, breakMinutes: 60, crossesMidnight: false),
  Shift(id: 's2', tenantId: 't', nameAr: 'ليلي', startTime: '22:00:00', endTime: '06:00:00', graceMinutes: 15, crossesMidnight: true),
  Shift(id: 's3', tenantId: 't', nameAr: 'مرن', flexible: true, requiredMinutes: 480, breakMinutes: 60),
];

Widget shiftsApp({Locale locale = const Locale('ar')}) => testApp(
      const SingleChildScrollView(child: Padding(padding: EdgeInsets.all(24), child: ShiftsTab())),
      locale: locale,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(hrSession)),
        shiftsProvider.overrideWith((ref) async => _shifts),
      ],
    );

void main() {
  setUpAll(setUpTestEnv);

  testWidgets('shifts table: times, night badge, flexible hours', (tester) async {
    await setViewSize(tester, const Size(1400, 900));
    await tester.pumpWidget(shiftsApp());
    await tester.pumpAndSettle();
    expect(find.text('٠٩:٠٠ – ١٧:٠٠'), findsOneWidget);
    expect(find.text('بتعدّي نص الليل'), findsOneWidget);
    expect(find.text('وردية مرنة · ٨:٠٠'), findsOneWidget);
  });

  testWidgets('dialog validates name and flags night shifts', (tester) async {
    await setViewSize(tester, const Size(1400, 1000));
    await tester.pumpWidget(shiftsApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('+ وردية'));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.byType(FilledButton)));
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byType(AlertDialog), matching: find.text('مطلوب')), findsOneWidget);
    expect(find.descendant(of: find.byType(AlertDialog), matching: find.text('بتعدّي نص الليل')), findsNothing);
  });

  testWidgets('edit opens with the shift values (English)', (tester) async {
    await setViewSize(tester, const Size(1400, 1000));
    await tester.pumpWidget(shiftsApp(locale: const Locale('en')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ليلي'));
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byType(AlertDialog), matching: find.text('22:00')), findsOneWidget);
    expect(find.descendant(of: find.byType(AlertDialog), matching: find.text('Crosses midnight')), findsOneWidget);
  });
}
