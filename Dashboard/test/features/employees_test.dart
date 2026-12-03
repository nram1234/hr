import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/domain/session.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/employees/data/employees_repository.dart';
import 'package:dashboard/features/employees/presentation/employees_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../fakes.dart';
import '../helpers.dart';

const _rows = [
  EmployeeRow(
    employee: Employee(id: 'e1', tenantId: 't', fullNameAr: 'أحمد سمير', fullNameEn: 'Ahmed Samir', email: 'ahmed.samir@niletech.test', workType: WorkType.hybrid, departmentId: 'd1', managerId: 'm1', shiftId: 's1'),
    today: DayStatus.present,
    device: Device(id: 'v1', employeeId: 'e1', platform: 'ios', model: 'iPhone 14', status: DeviceStatus.active),
  ),
  EmployeeRow(
    employee: Employee(id: 'e2', tenantId: 't', fullNameAr: 'نور عادل', email: 'nour.adel@niletech.test', workType: WorkType.remote),
    today: DayStatus.remote,
    pendingDevice: true,
  ),
  EmployeeRow(
    employee: Employee(id: 'e3', tenantId: 't', fullNameAr: 'يوسف عبدالله', email: 'youssef.a@niletech.test'),
    today: DayStatus.notYet,
    mockToday: true,
  ),
];

(Widget, List<String>) employeesApp({Locale locale = const Locale('ar'), Brightness brightness = Brightness.light, bool readOnly = false}) {
  final visited = <String>[];
  final router = GoRouter(
    initialLocation: '/employees',
    routes: [
      GoRoute(path: '/employees', builder: (_, s) {
        visited.add(s.uri.toString());
        return SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: EmployeesPage(query: EmployeeQuery.fromUri(s.uri.queryParameters))));
      }, routes: [GoRoute(path: ':id', builder: (_, s) => Text('profile ${s.pathParameters['id']}'))]),
    ],
  );
  return (
    testApp(
      Router.withConfig(config: router),
      locale: locale,
      brightness: brightness,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(readOnly ? execSession : hrSession)),
        employeePageProvider.overrideWith((ref, q) async => const EmployeePage(rows: _rows, total: 168)),
        departmentsProvider.overrideWith((ref) async => const [Department(id: 'd1', tenantId: 't', nameAr: 'الموبايل', nameEn: 'Mobile')]),
        branchesProvider.overrideWith((ref) async => const [Branch(id: 'b1', tenantId: 't', nameAr: 'المقر')]),
        shiftsProvider.overrideWith((ref) async => const [Shift(id: 's1', tenantId: 't', nameAr: 'صباحي ٩–٥', nameEn: 'Morning 9–5')]),
        directoryProvider.overrideWith((ref) async => const [DirectoryEntry(id: 'm1', tenantId: 't', fullNameAr: 'محمد علي', fullNameEn: 'Mohamed Ali')]),
      ],
    ),
    visited,
  );
}

class FixedSession extends SessionController {
  FixedSession(this.value);
  final AppSession? value;
  @override
  AppSession? build() => value;
}

void main() {
  setUpAll(setUpTestEnv);

  for (final (locale, brightness) in variants) {
    testWidgets('employees table · ${locale.languageCode} · ${brightness.name}', (tester) async {
      await setViewSize(tester, const Size(1400, 1100));
      await tester.pumpWidget(employeesApp(locale: locale, brightness: brightness).$1);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final ar = locale.languageCode == 'ar';
      expect(find.text(ar ? 'أحمد سمير' : 'Ahmed Samir'), findsOneWidget);
      expect(find.text(ar ? 'محمد علي' : 'Mohamed Ali'), findsOneWidget);
      expect(find.text(ar ? 'طلب تغيير معلّق' : 'Change request pending'), findsOneWidget);
      expect(find.text(ar ? 'محاولة Mock' : 'Mock attempt'), findsOneWidget);
      expect(find.text('iPhone 14'), findsOneWidget);
      expect(find.text(ar ? 'عرض ١ – ٢٥ من ١٦٨' : 'Showing 1–25 of 168'), findsOneWidget);
    });
  }

  testWidgets('type filter and paging go into the URL', (tester) async {
    await setViewSize(tester, const Size(1400, 1100));
    final (app, visited) = employeesApp();
    await tester.pumpWidget(app);
    await tester.pumpAndSettle();
    await tester.tap(find.text('ميداني').first);
    await tester.pumpAndSettle();
    expect(visited.last, '/employees?type=field');
    await tester.tap(find.byTooltip('التالي'));
    await tester.pumpAndSettle();
    expect(visited.last, '/employees?type=field&page=1');
  });

  testWidgets('row opens the profile', (tester) async {
    await setViewSize(tester, const Size(1400, 1100));
    await tester.pumpWidget(employeesApp().$1);
    await tester.pumpAndSettle();
    await tester.tap(find.text('نور عادل'));
    await tester.pumpAndSettle();
    expect(find.text('profile e2'), findsOneWidget);
  });

  testWidgets('executive sees no write actions', (tester) async {
    await setViewSize(tester, const Size(1400, 1100));
    await tester.pumpWidget(employeesApp(readOnly: true).$1);
    await tester.pumpAndSettle();
    expect(find.text('إضافة موظف'), findsNothing);
    expect(find.text('استيراد من Excel'), findsNothing);
  });

  test('query ↔ URL round trip and search sanitising', () {
    final q = EmployeeQuery.fromUri({'q': 'أحمد', 'type': 'hybrid', 'dept': 'd1', 'page': '2', 'size': '50', 'asc': '0'});
    expect(EmployeeQuery.fromUri(q.toUri()), q);
    expect(q.type, WorkType.hybrid);
    expect(EmployeeQuery.fromUri({'size': '7'}).size, 25);
    expect(sanitizeSearch('a,b(c)*%'), 'a b c');
  });
}
