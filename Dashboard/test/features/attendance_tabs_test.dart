import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/attendance/data/attendance_admin.dart';
import 'package:dashboard/features/attendance/presentation/attendance_tabs.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';
import '../helpers.dart';

class FakeDecisions implements AttendanceDecisions {
  final calls = <String>[];
  @override
  Future<void> regularization(String id, {required bool approve, String? note}) async => calls.add('reg $id $approve $note');
  @override
  Future<void> exception(String eventId, {required bool approve, String? note}) async => calls.add('exc $eventId $approve $note');
}

final _d = DateTime(2026, 11, 25);

Widget tabApp(Widget tab, FakeDecisions decisions, {Locale locale = const Locale('ar')}) => testApp(
      SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: tab)),
      locale: locale,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(hrSession)),
        attendanceDecisionsProvider.overrideWithValue(decisions),
        pendingRegularizationsProvider.overrideWith((ref) async => [
              Regularization(id: 'r1', employeeId: 'ahmed', workDate: _d, requestedOut: DateTime(2026, 11, 25, 17, 5), reason: 'نسيت أسجل انصراف', status: RequestStatus.pendingManager),
            ]),
        pendingExceptionsProvider.overrideWith((ref) async => [
              AttendanceEvent(id: 'x1', tenantId: 't', employeeId: 'mona', kind: 'in', workDate: _d, serverTime: DateTime(2026, 11, 25, 9, 47), result: EventResult.pendingException, siteId: 'rokn', distanceM: 380, accuracyM: 12, exceptionReason: 'اجتماع مع العميل'),
            ]),
        monthlySummaryProvider.overrideWith((ref, m) async => summarize([
              AttendanceDay(id: '1', employeeId: 'ahmed', workDate: _d, status: DayStatus.present, workedMinutes: 480),
              AttendanceDay(id: '2', employeeId: 'ahmed', workDate: _d.add(const Duration(days: 1)), status: DayStatus.late, lateMinutes: 21, workedMinutes: 450, overtimeMinutes: 30),
              AttendanceDay(id: '3', employeeId: 'ahmed', workDate: _d.add(const Duration(days: 2)), status: DayStatus.absent),
            ])),
        directoryProvider.overrideWith((ref) async => const [
              DirectoryEntry(id: 'ahmed', tenantId: 't', fullNameAr: 'أحمد سمير', fullNameEn: 'Ahmed Samir'),
              DirectoryEntry(id: 'mona', tenantId: 't', fullNameAr: 'منى خالد'),
            ]),
        sitesProvider.overrideWith((ref) async => const [Site(id: 'rokn', tenantId: 't', nameAr: 'رُكن ماركت', kind: SiteKind.client, lat: 30, lng: 31)]),
      ],
    );

void main() {
  setUpAll(setUpTestEnv);

  test('monthly summary aggregates per employee', () {
    final rows = summarize([
      AttendanceDay(id: '1', employeeId: 'a', workDate: _d, status: DayStatus.late, lateMinutes: 20, workedMinutes: 400),
      AttendanceDay(id: '2', employeeId: 'a', workDate: _d, status: DayStatus.leave),
      AttendanceDay(id: '3', employeeId: 'b', workDate: _d, status: DayStatus.remote, workedMinutes: 480, overtimeMinutes: 15),
    ]);
    final a = rows.firstWhere((r) => r.employeeId == 'a');
    expect((a.present, a.lateDays, a.lateMinutes, a.leave, a.workedMinutes), (1, 1, 20, 1, 400));
    expect(rows.firstWhere((r) => r.employeeId == 'b').overtimeMinutes, 15);
  });

  testWidgets('regularization approve with a note', (tester) async {
    await setViewSize(tester, const Size(1400, 1000));
    final decisions = FakeDecisions();
    await tester.pumpWidget(tabApp(const RegularizationsTab(), decisions));
    await tester.pumpAndSettle();
    expect(find.text('أحمد سمير'), findsOneWidget);
    expect(find.text('السبب: نسيت أسجل انصراف'), findsOneWidget);
    await tester.tap(find.text('موافقة'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'تمام');
    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.byType(FilledButton)));
    await tester.pumpAndSettle();
    expect(decisions.calls, ['reg r1 true تمام']);
  });

  testWidgets('exception shows distance, accuracy, reason; reject', (tester) async {
    await setViewSize(tester, const Size(1400, 1000));
    final decisions = FakeDecisions();
    await tester.pumpWidget(tabApp(const ExceptionsTab(), decisions));
    await tester.pumpAndSettle();
    expect(find.textContaining('٣٨٠ م من رُكن ماركت'), findsOneWidget);
    expect(find.text('السبب: اجتماع مع العميل'), findsOneWidget);
    await tester.tap(find.text('رفض'));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.byType(FilledButton)));
    await tester.pumpAndSettle();
    expect(decisions.calls, ['exc x1 false null']);
  });

  testWidgets('monthly log (English)', (tester) async {
    await setViewSize(tester, const Size(1400, 1000));
    await tester.pumpWidget(tabApp(const MonthlyLogTab(), FakeDecisions(), locale: const Locale('en')));
    await tester.pumpAndSettle();
    expect(find.text('Ahmed Samir'), findsOneWidget);
    expect(find.text('15:30'), findsOneWidget);
  });
}
