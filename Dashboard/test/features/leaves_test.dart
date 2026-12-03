import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/leaves/data/leaves_repository.dart';
import 'package:dashboard/features/leaves/presentation/leaves_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';
import '../helpers.dart';

class FakeLeaveActions implements LeaveActions {
  final calls = <String>[];
  @override
  Ref get ref => throw UnimplementedError();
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

Widget leavesApp(FakeLeaveActions actions, {Locale locale = const Locale('ar'), Brightness brightness = Brightness.light, String tab = 'requests'}) => testApp(
      SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: LeavesPage(tab: tab))),
      locale: locale,
      brightness: brightness,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(hrSession)),
        leaveActionsProvider.overrideWithValue(actions),
        leaveQueueProvider.overrideWith((ref) async => queueFixture()),
        monthCalendarProvider.overrideWith((ref, m) async => [
              LeaveCalendarEntry(id: 'c1', employeeId: 'sara', leaveTypeId: 'annual', startDate: DateTime(m.year, m.month, 2), endDate: DateTime(m.year, m.month, 4), status: RequestStatus.approved),
              LeaveCalendarEntry(id: 'c2', employeeId: 'karim', leaveTypeId: 'annual', startDate: DateTime(m.year, m.month, 3), endDate: DateTime(m.year, m.month, 3), status: RequestStatus.approved),
            ]),
        holidaysProvider.overrideWith((ref) async => [Holiday(id: 'h1', date: DateTime(DateTime.now().year + 1, 1, 7), nameAr: 'عيد الميلاد المجيد', nameEn: 'Coptic Christmas')]),
        tenantProvider.overrideWith((ref) async => const Tenant(id: 't', name: 'نايل تك', code: 'NILE-TECH')),
        balancesProvider.overrideWith((ref, y) async => [
              LeaveBalance(id: 'b1', employeeId: 'ahmed', leaveTypeId: 'annual', year: y, entitled: 21, used: 7, pending: 3, available: 11),
            ]),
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

  test('leave counts per day', () {
    final m = DateTime(2026, 12);
    final counts = leaveCounts(m, [
      LeaveCalendarEntry(id: 'a', employeeId: 'x', leaveTypeId: 't', startDate: DateTime(2026, 11, 30), endDate: DateTime(2026, 12, 2), status: RequestStatus.approved),
      LeaveCalendarEntry(id: 'b', employeeId: 'y', leaveTypeId: 't', startDate: DateTime(2026, 12, 2), endDate: DateTime(2026, 12, 2), status: RequestStatus.approved),
    ]);
    expect(counts.length, 31);
    expect((counts[1], counts[2], counts[3]), (1, 2, 0));
  });

  testWidgets('calendar heatmap and upcoming holidays', (tester) async {
    await setViewSize(tester, const Size(1500, 1300));
    await tester.pumpWidget(leavesApp(FakeLeaveActions()));
    await tester.pumpAndSettle();
    expect(find.text('عيد الميلاد المجيد'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'٣ .*: ٢ في إجازة')), findsOneWidget);
    expect(find.text('ج'), findsOneWidget);
  });

  testWidgets('balances tab shows the year and adjust action', (tester) async {
    await setViewSize(tester, const Size(1500, 1300));
    await tester.pumpWidget(leavesApp(FakeLeaveActions(), tab: 'balances'));
    await tester.pumpAndSettle();
    expect(find.text('أحمد سمير'), findsOneWidget);
    expect(find.text('١١'), findsOneWidget);
    expect(find.byTooltip('تعديل الرصيد'), findsOneWidget);
  });

  testWidgets('holidays tab lists and offers add (English)', (tester) async {
    await setViewSize(tester, const Size(1500, 1300));
    await tester.pumpWidget(leavesApp(FakeLeaveActions(), tab: 'holidays', locale: const Locale('en')));
    await tester.pumpAndSettle();
    expect(find.text('Coptic Christmas'), findsOneWidget);
    expect(find.text('Add holiday'), findsOneWidget);
  });
}
