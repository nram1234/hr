import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/export/xlsx.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/attendance/data/attendance_admin.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/leaves/data/leaves_repository.dart';
import 'package:dashboard/features/reports/data/reports.dart';
import 'package:dashboard/features/reports/presentation/reports_page.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';
import '../helpers.dart';

final _d = DateTime(2026, 11, 2);
final _days = [
  AttendanceDay(id: '1', employeeId: 'karim', workDate: _d, status: DayStatus.late, lateMinutes: 40, workedMinutes: 420),
  AttendanceDay(id: '2', employeeId: 'karim', workDate: _d.add(const Duration(days: 1)), status: DayStatus.absent),
  AttendanceDay(id: '3', employeeId: 'ahmed', workDate: _d, status: DayStatus.present, workedMinutes: 480),
  AttendanceDay(id: '4', employeeId: 'mona', workDate: _d, status: DayStatus.field, lateMinutes: 0, workedMinutes: 500),
];
const _people = {
  'karim': DirectoryEntry(id: 'karim', tenantId: 't', fullNameAr: 'كريم مجدي', departmentId: 'mobile'),
  'ahmed': DirectoryEntry(id: 'ahmed', tenantId: 't', fullNameAr: 'أحمد سمير', fullNameEn: 'Ahmed Samir', departmentId: 'mobile', workType: WorkType.hybrid),
  'mona': DirectoryEntry(id: 'mona', tenantId: 't', fullNameAr: 'منى خالد', departmentId: 'sales', workType: WorkType.field),
};
const _depts = [Department(id: 'mobile', tenantId: 't', nameAr: 'الموبايل', nameEn: 'Mobile'), Department(id: 'sales', tenantId: 't', nameAr: 'المبيعات', nameEn: 'Sales')];

Widget reportsApp(Map<String, String> params, {Locale locale = const Locale('ar'), Brightness brightness = Brightness.light}) => testApp(
      SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: ReportsPage(params: params))),
      locale: locale,
      brightness: brightness,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(hrSession)),
        monthlySummaryProvider.overrideWith((ref, m) async => summarize(_days)),
        balancesProvider.overrideWith((ref, y) async => [LeaveBalance(id: 'b', employeeId: 'ahmed', leaveTypeId: 'annual', year: y, entitled: 21, used: 7, available: 14)]),
        leaveTypesProvider.overrideWith((ref) async => const [LeaveType(id: 'annual', tenantId: 't', code: 'annual', nameAr: 'سنوية', nameEn: 'Annual')]),
        directoryProvider.overrideWith((ref) async => _people.values.toList()),
        departmentsProvider.overrideWith((ref) async => _depts),
      ],
    );

void main() {
  setUpAll(setUpTestEnv);

  test('lateness by department sorts by minutes per employee', () {
    final rows = latenessByDepartment(summarize(_days), _people);
    expect(rows.first.departmentId, 'mobile');
    expect(rows.first.lateMinutesPerEmployee, 20); // 40 min / 2 people
    expect(rows.first.absentDays, 1);
    expect(filterRows(summarize(_days), _people, type: WorkType.field).single.employeeId, 'mona');
  });

  for (final (locale, brightness) in variants) {
    testWidgets('lateness report · ${locale.languageCode} · ${brightness.name}', (tester) async {
      await setViewSize(tester, const Size(1500, 1400));
      await tester.pumpWidget(reportsApp(const {'month': '2026-11'}, locale: locale, brightness: brightness));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final ar = locale.languageCode == 'ar';
      expect(find.textContaining(ar ? 'الموبايل فيه أعلى تأخير: ٢٠ دقيقة' : 'Mobile has the most lateness: 20 minutes', findRichText: true), findsOneWidget);
      expect(find.text(ar ? 'في المرحلة الجاية' : 'Coming in phase 2'), findsNothing);
      expect(find.text(ar ? 'قريبًا' : 'Soon'), findsNWidgets(4));
    });
  }

  testWidgets('monthly attendance report filtered by department', (tester) async {
    await setViewSize(tester, const Size(1500, 1400));
    await tester.pumpWidget(reportsApp(const {'report': 'monthly_attendance', 'month': '2026-11', 'dept': 'sales'}));
    await tester.pumpAndSettle();
    expect(find.text('منى خالد'), findsOneWidget);
    expect(find.text('كريم مجدي'), findsNothing);
  });

  testWidgets('leave balances report (English)', (tester) async {
    await setViewSize(tester, const Size(1500, 1400));
    await tester.pumpWidget(reportsApp(const {'report': 'leave_balances'}, locale: const Locale('en')));
    await tester.pumpAndSettle();
    expect(find.text('7 used · 14 left'), findsOneWidget);
  });

  testWidgets('attendance sheet exports with Arabic headers', (tester) async {
    await tester.pumpWidget(testApp(Builder(builder: (context) {
      final bytes = buildXlsx({'x': MonthlyAttendanceReport.sheet(lookupAppLocalizationsForTest(), 'ar', summarize(_days), _people, {for (final d in _depts) d.id: d})})!;
      final rows = Excel.decodeBytes(bytes).tables['x']!.rows;
      expect(rows.first.first!.value.toString(), 'الموظف');
      expect(rows.length, 4);
      return const SizedBox();
    })));
  });
}
