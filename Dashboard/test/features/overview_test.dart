import 'dart:convert';
import 'dart:io';

import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/export/xlsx.dart';
import 'package:dashboard/core/l10n/l10n.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/overview/data/overview_repository.dart';
import 'package:dashboard/features/overview/presentation/overview_page.dart';
import 'package:dashboard/features/overview/presentation/overview_sections.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../helpers.dart';

TenantToday todayFixture() =>
    TenantToday.fromJson(jsonDecode(File('test/fixtures/tenant_today.json').readAsStringSync()) as Map<String, dynamic>);
List<TrendPoint> trendFixture() => (jsonDecode(File('test/fixtures/tenant_trend.json').readAsStringSync()) as List)
    .map((e) => TrendPoint.fromJson(e as Map<String, dynamic>))
    .toList();

Widget overviewApp({Locale locale = const Locale('ar'), Brightness brightness = Brightness.light, Object? error}) {
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, s) => SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: OverviewPage(branchId: s.uri.queryParameters['branch'])))),
    GoRoute(path: '/employees', builder: (_, _) => const Text('employees page')),
    GoRoute(path: '/leaves', builder: (_, _) => const Text('leaves page')),
    GoRoute(path: '/attendance', builder: (_, _) => const Text('attendance page')),
  ]);
  return testApp(
    Router.withConfig(config: router),
    locale: locale,
    brightness: brightness,
    overrides: [
      tenantTodayProvider.overrideWith((ref, f) async => error != null ? throw error : todayFixture()),
      tenantTrendProvider.overrideWith((ref, f) async => trendFixture()),
      branchesProvider.overrideWith((ref) async => const [Branch(id: 'b1', tenantId: 't', nameAr: 'المقر · القاهرة الجديدة', nameEn: 'HQ')]),
      departmentsProvider.overrideWith((ref) async => const [Department(id: 'd1', tenantId: 't', nameAr: 'الموبايل', nameEn: 'Mobile')]),
      sitesProvider.overrideWith((ref) async => const <Site>[]),
    ],
  );
}

void main() {
  setUpAll(setUpTestEnv);

  for (final (locale, brightness) in variants) {
    testWidgets('overview KPIs + pending · ${locale.languageCode} · ${brightness.name}', (tester) async {
      await setViewSize(tester, const Size(1400, 1600));
      await tester.pumpWidget(overviewApp(locale: locale, brightness: brightness));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final t = todayFixture();
      final ar = locale.languageCode == 'ar';
      expect(find.text(ar ? 'لوحة اليوم' : 'Today'), findsOneWidget);
      expect(find.text(ar ? 'لسه مسجّلش' : 'Not checked in'), findsOneWidget);
      expect(find.text(Fmt.number(t.counts.present, locale.languageCode)), findsWidgets);
      expect(find.text(ar ? 'مستني موافقتك' : 'Waiting for you'), findsOneWidget);
    });
  }

  testWidgets('error state offers retry', (tester) async {
    await setViewSize(tester, const Size(1400, 1000));
    await tester.pumpWidget(overviewApp(error: Exception('x')));
    await tester.pumpAndSettle();
    expect(find.text('حاول تاني'), findsOneWidget);
  });

  testWidgets('pending row opens its queue', (tester) async {
    await setViewSize(tester, const Size(1400, 1600));
    await tester.pumpWidget(overviewApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('طلبات إجازة'));
    await tester.pumpAndSettle();
    expect(find.text('leaves page'), findsOneWidget);
  });

  testWidgets('alerts, branch map and trend render from real data', (tester) async {
    await setViewSize(tester, const Size(1400, 1600));
    await tester.pumpWidget(overviewApp());
    await tester.pumpAndSettle();
    expect(find.text('طلب تغيير جهاز'), findsOneWidget);
    expect(find.text('نسبة الحضور · آخر ١٤ يوم عمل'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('في آخر ١٤ يوم عمل')), findsOneWidget);
  });

  testWidgets('Excel export has 3 sheets with Arabic headers', (tester) async {
    await tester.pumpWidget(testApp(Builder(builder: (context) {
      final bytes = buildXlsx(OverviewExportButton.sheets(context.l10n, 'ar', todayFixture(), trendFixture()));
      final book = Excel.decodeBytes(bytes!);
      expect(book.tables.keys, containsAll(['لوحة اليوم', 'الفرع']));
      expect(book.tables['لوحة اليوم']!.rows[1][0]!.value.toString(), 'حاضر');
      expect(book.tables['نسبة الحضور · آخر ١٤ يوم عمل']!.maxRows, 15);
      return const SizedBox();
    })));
  });

  test('provider family keys on filters', () {
    final container = ProviderContainer(overrides: [tenantTodayProvider.overrideWith((ref, f) async => todayFixture())]);
    addTearDown(container.dispose);
    expect(container.read(tenantTodayProvider((branchId: 'a', departmentId: null))), isA<AsyncLoading<TenantToday>>());
  });
}
