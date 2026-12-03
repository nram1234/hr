import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/employees/data/profile_repository.dart';
import 'package:dashboard/features/employees/presentation/profile/employee_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../fakes.dart';
import '../helpers.dart';

final _today = DateTime.now();
final profileFixture = EmployeeProfile(
  employee: Employee(id: 'e1', tenantId: 't', fullNameAr: 'أحمد سمير', fullNameEn: 'Ahmed Samir', jobTitle: 'Flutter Developer', departmentId: 'd1', managerId: 'm1', workType: WorkType.hybrid,
      hybridSchedule: const {'sun': 'office', 'mon': 'office', 'tue': 'remote', 'wed': 'office', 'thu': 'remote'}, hiredAt: DateTime(2022, 3)),
  today: AttendanceDay(id: 'd', employeeId: 'e1', workDate: _today, status: DayStatus.present, firstIn: DateTime(_today.year, _today.month, _today.day, 8, 42)),
  log: [
    LogRow(
      day: AttendanceDay(id: 'd1', employeeId: 'e1', workDate: _today, status: DayStatus.present, firstIn: DateTime(_today.year, _today.month, _today.day, 8, 42)),
      checkIn: AttendanceEvent(id: 'ev', tenantId: 't', employeeId: 'e1', kind: 'in', workDate: _today, serverTime: _today, result: EventResult.accepted, siteId: 'hq', distanceM: 42),
    ),
    LogRow(day: AttendanceDay(id: 'd2', employeeId: 'e1', workDate: _today.subtract(const Duration(days: 6)), status: DayStatus.present, firstIn: _today, needsRegularization: true, autoClosed: true)),
  ],
  stats: const ProfileStats(daysPresent: 16, lateDays: 2, lateMinutes: 34, overtimeMinutes: 375, projectMinutes: 148 * 60),
  balances: const [LeaveBalance(id: 'b', employeeId: 'e1', leaveTypeId: 'lt-annual', year: 2026, entitled: 21, used: 7, available: 14)],
  requests: const [],
  projects: [ProjectAssignment(projectId: 'p', name: 'تطبيق «رُكن» للتجارة', role: 'Flutter Developer', joinedOn: DateTime(2026, 9), minutes: 210 * 60)],
  evaluations: [EvaluationResultRow(cycleName: 'تقييم نوفمبر', periodStart: DateTime(2026, 11), total: 87, breakdown: const {'projects': 35, 'kpis': 21, 'discipline': 17, 'behavior': 14})],
  device: const Device(id: 'v', employeeId: 'e1', platform: 'ios', model: 'iPhone 14', status: DeviceStatus.active),
);

Widget profileApp({Locale locale = const Locale('ar'), Brightness brightness = Brightness.light, String tab = 'overview'}) {
  final router = GoRouter(initialLocation: '/employees/e1${tab == 'overview' ? '' : '?tab=$tab'}', routes: [
    GoRoute(path: '/employees', builder: (_, _) => const Text('list'), routes: [
      GoRoute(path: ':id', builder: (_, s) => SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: EmployeeProfilePage(employeeId: 'e1', tab: s.uri.queryParameters['tab'] ?? 'overview')))),
    ]),
  ]);
  return testApp(
    Router.withConfig(config: router),
    locale: locale,
    brightness: brightness,
    overrides: [
      sessionProvider.overrideWith(() => FixedSession(hrSession)),
      employeeProfileProvider.overrideWith((ref, id) async => profileFixture),
      employeeAuditProvider.overrideWith((ref, id) async => [AuditEntry(id: 1, action: 'update', entity: 'employees', at: DateTime(2026, 12, 3), before: const {'job_title': null}, after: const {'job_title': 'Flutter Developer'})]),
      departmentsProvider.overrideWith((ref) async => const [Department(id: 'd1', tenantId: 't', nameAr: 'الموبايل', nameEn: 'Mobile')]),
      directoryProvider.overrideWith((ref) async => const [DirectoryEntry(id: 'm1', tenantId: 't', fullNameAr: 'محمد علي', fullNameEn: 'Mohamed Ali')]),
      sitesProvider.overrideWith((ref) async => const [Site(id: 'hq', tenantId: 't', nameAr: 'المقر', nameEn: 'HQ', lat: 30, lng: 31)]),
      leaveTypesProvider.overrideWith((ref) async => const [LeaveType(id: 'lt-annual', tenantId: 't', code: 'annual', nameAr: 'سنوية', nameEn: 'Annual')]),
    ],
  );
}

void main() {
  setUpAll(setUpTestEnv);

  for (final (locale, brightness) in variants) {
    testWidgets('profile overview · ${locale.languageCode} · ${brightness.name}', (tester) async {
      await setViewSize(tester, const Size(1400, 1400));
      await tester.pumpWidget(profileApp(locale: locale, brightness: brightness));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final ar = locale.languageCode == 'ar';
      expect(find.text(ar ? 'أحمد سمير' : 'Ahmed Samir'), findsOneWidget);
      expect(find.text(ar ? 'حاضر · ٠٨:٤٢' : 'Present · 08:42'), findsOneWidget);
      expect(find.text(ar ? 'المدير: محمد علي' : 'Manager: Mohamed Ali'), findsOneWidget);
      expect(find.text(ar ? 'المقر · ٤٢ م' : 'HQ · 42 m'), findsOneWidget);
      expect(find.text(ar ? 'ناقص' : 'Missing check-out'), findsOneWidget);
      expect(find.textContaining(ar ? 'الإحداثيات بتتمسح بعد ٩٠ يوم' : 'Coordinates are deleted after 90 days'), findsOneWidget);
      expect(find.text(ar ? '١٤' : '14'), findsWidgets);
    });
  }

  testWidgets('leaves tab shows balances', (tester) async {
    await setViewSize(tester, const Size(1400, 1200));
    await tester.pumpWidget(profileApp(tab: 'leaves'));
    await tester.pumpAndSettle();
    expect(find.text('سنوية'), findsOneWidget);
    expect(find.text('المتاح'), findsOneWidget);
  });

  testWidgets('evaluations tab shows the formula breakdown', (tester) async {
    await setViewSize(tester, const Size(1400, 1200));
    await tester.pumpWidget(profileApp(tab: 'evaluations'));
    await tester.pumpAndSettle();
    expect(find.text('تقييم نوفمبر'), findsOneWidget);
    expect(find.text('أداء المشاريع'), findsOneWidget);
    expect(find.text('٨٧'), findsOneWidget);
  });

  testWidgets('audit tab summarises changes', (tester) async {
    await setViewSize(tester, const Size(1400, 1200));
    await tester.pumpWidget(profileApp(tab: 'audit'));
    await tester.pumpAndSettle();
    expect(find.text('job_title: — → Flutter Developer'), findsOneWidget);
  });

  testWidgets('reset device asks for confirmation', (tester) async {
    await setViewSize(tester, const Size(1400, 1200));
    await tester.pumpWidget(profileApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('إعادة ربط الجهاز'));
    await tester.pumpAndSettle();
    expect(find.textContaining('الجهاز الحالي هيتلغى'), findsOneWidget);
    await tester.tap(find.text('إلغاء'));
    await tester.pumpAndSettle();
    expect(find.textContaining('الجهاز الحالي هيتلغى'), findsNothing);
  });
}
