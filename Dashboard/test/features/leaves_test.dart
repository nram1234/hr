import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/leaves/data/leaves_repository.dart';
import 'package:dashboard/features/leaves/presentation/leaves_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';
import '../helpers.dart';

class FakeLeaveActions implements LeaveActions {
  final calls = <String>[];
  @override
  Future<BulkDecision> bulk(List<String> ids, {required bool approve, String? note}) async {
    calls.add('bulk ${ids.join(',')} $approve');
    return BulkDecision(decided: ids);
  }

  @override
  Future<void> decide(String id, {required bool approve, String? note}) async => calls.add('decide $id $approve');
}

final ahmedReq = LeaveRequest(id: 'r-ahmed', tenantId: 't', employeeId: 'ahmed', leaveTypeId: 'annual', startDate: DateTime(2026, 12, 13), endDate: DateTime(2026, 12, 15), workingDays: 3, status: RequestStatus.pendingHr);
final karimReq = LeaveRequest(id: 'r-karim', tenantId: 't', employeeId: 'karim', leaveTypeId: 'annual', startDate: DateTime(2026, 12, 21), endDate: DateTime(2026, 12, 21), workingDays: 1, status: RequestStatus.pendingManager);
final saraCal = LeaveCalendarEntry(id: 'r-sara', employeeId: 'sara', leaveTypeId: 'annual', startDate: DateTime(2026, 12, 2), endDate: DateTime(2026, 12, 14), status: RequestStatus.approved, departmentId: 'mobile');

LeaveQueue queueFixture() => LeaveQueue(
      requests: [ahmedReq, karimReq],
      balances: {
        ('ahmed', 'annual:2026'): const LeaveBalance(id: 'b', employeeId: 'ahmed', leaveTypeId: 'annual', year: 2026, entitled: 21, used: 7, pending: 3, available: 11),
      },
      calendar: [saraCal],
      onLeaveToday: 1,
    );

Widget leavesApp(FakeLeaveActions actions, {Locale locale = const Locale('ar'), Brightness brightness = Brightness.light}) => testApp(
      const SingleChildScrollView(child: Padding(padding: EdgeInsets.all(24), child: LeavesPage())),
      locale: locale,
      brightness: brightness,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(hrSession)),
        leaveActionsProvider.overrideWithValue(actions),
        leaveQueueProvider.overrideWith((ref) async => queueFixture()),
        leaveTypesProvider.overrideWith((ref) async => const [LeaveType(id: 'annual', tenantId: 't', code: 'annual', nameAr: 'سنوية', nameEn: 'Annual')]),
        departmentsProvider.overrideWith((ref) async => const [Department(id: 'mobile', tenantId: 't', nameAr: 'الموبايل', nameEn: 'Mobile')]),
        directoryProvider.overrideWith((ref) async => const [
              DirectoryEntry(id: 'ahmed', tenantId: 't', fullNameAr: 'أحمد سمير', fullNameEn: 'Ahmed Samir', departmentId: 'mobile'),
              DirectoryEntry(id: 'karim', tenantId: 't', fullNameAr: 'كريم مجدي', departmentId: 'mobile'),
              DirectoryEntry(id: 'sara', tenantId: 't', fullNameAr: 'سارة محمود', fullNameEn: 'Sara Mahmoud', departmentId: 'mobile'),
            ]),
      ],
    );

void main() {
  setUpAll(setUpTestEnv);

  test('conflicts: same department, overlapping dates, not self', () {
    expect(conflictsFor(ahmedReq, 'mobile', [saraCal]).map((c) => c.employeeId), ['sara']);
    expect(conflictsFor(ahmedReq, 'sales', [saraCal]), isEmpty);
    expect(conflictsFor(karimReq, 'mobile', [saraCal]), isEmpty);
  });

  for (final (locale, brightness) in variants) {
    testWidgets('requests table · ${locale.languageCode} · ${brightness.name}', (tester) async {
      await setViewSize(tester, const Size(1500, 1200));
      await tester.pumpWidget(leavesApp(FakeLeaveActions(), locale: locale, brightness: brightness));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final ar = locale.languageCode == 'ar';
      expect(find.text(ar ? '١٤ ← ١١' : '14 ← 11'), findsOneWidget);
      expect(find.text(ar ? 'تعارض مع سارة محمود ١٣ ديسمبر' : 'Overlaps with Sara Mahmoud on 13 Dec'), findsOneWidget);
      expect(find.text(ar ? 'بعد المدير · مستني HR' : 'Manager approved · awaiting HR'), findsOneWidget);
      expect(find.text(ar ? 'عند المدير' : 'With manager'), findsOneWidget);
      expect(find.text(ar ? '٢ طلب مستني · ١ في إجازة النهارده' : '2 requests waiting · 1 on leave today'), findsOneWidget);
    });
  }

  testWidgets('only HR-stage requests can be bulk-approved', (tester) async {
    await setViewSize(tester, const Size(1500, 1200));
    final actions = FakeLeaveActions();
    await tester.pumpWidget(leavesApp(actions));
    await tester.pumpAndSettle();
    final boxes = find.byType(Checkbox);
    // header checkbox + 2 rows
    await tester.tap(boxes.at(2)); // Karim (pending manager) → ignored
    await tester.pump();
    expect(find.textContaining('٠ متحددين', findRichText: true), findsOneWidget);
    await tester.tap(boxes.at(1)); // Ahmed (pending HR)
    await tester.pump();
    expect(find.textContaining('١ متحددين', findRichText: true), findsOneWidget);
    await tester.tap(find.text('اعتماد المحدد'));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.byType(FilledButton)));
    await tester.pumpAndSettle();
    expect(actions.calls, ['bulk r-ahmed true']);
  });
}
