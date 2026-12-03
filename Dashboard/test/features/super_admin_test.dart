import 'dart:convert';
import 'dart:io';

import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/domain/session.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/super_admin/data/sa_repository.dart';
import 'package:dashboard/features/super_admin/presentation/tenant_detail_page.dart';
import 'package:dashboard/features/super_admin/presentation/tenants_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../fakes.dart';
import '../helpers.dart';

const saSession = AppSession(userId: 'sa', email: 'sa@hrsaas.test', platformAdmin: true);
SaTenantList listFixture() => SaTenantList.fromJson(jsonDecode(File('test/fixtures/sa_list_tenants.json').readAsStringSync()) as Map<String, dynamic>);
SaTenantDetail detailFixture() => SaTenantDetail.fromJson(jsonDecode(File('test/fixtures/sa_tenant_detail.json').readAsStringSync()) as Map<String, dynamic>);

(Widget, List<String>) saApp({Locale locale = const Locale('ar'), Brightness brightness = Brightness.light, String start = '/sa/tenants'}) {
  final visited = <String>[];
  final router = GoRouter(initialLocation: start, routes: [
    GoRoute(path: '/sa/tenants', builder: (_, s) {
      visited.add(s.uri.toString());
      return SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: TenantsPage(search: s.uri.queryParameters['q'] ?? '', status: TenantStatus.values.where((t) => statusWire(t) == s.uri.queryParameters['status']).firstOrNull)));
    }, routes: [
      GoRoute(path: ':id', builder: (_, s) => SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: TenantDetailPage(tenantId: s.pathParameters['id']!)))),
    ]),
  ]);
  return (
    testApp(Router.withConfig(config: router), locale: locale, brightness: brightness, overrides: [
      sessionProvider.overrideWith(() => FixedSession(saSession)),
      saTenantsProvider.overrideWith((ref, f) async => listFixture()),
      saTenantDetailProvider.overrideWith((ref, id) async => detailFixture()),
      plansProvider.overrideWith((ref) async => const [Plan(id: 'p', code: 'starter', nameAr: 'Starter', nameEn: 'Starter', maxEmployees: 20)]),
    ]),
    visited,
  );
}

void main() {
  setUpAll(setUpTestEnv);

  for (final (locale, brightness) in variants) {
    testWidgets('tenants list · ${locale.languageCode} · ${brightness.name}', (tester) async {
      await setViewSize(tester, const Size(1500, 1300));
      await tester.pumpWidget(saApp(locale: locale, brightness: brightness).$1);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final ar = locale.languageCode == 'ar';
      expect(find.text(ar ? 'نايل تك' : 'Nile Tech'), findsOneWidget);
      expect(find.text(ar ? 'متأخر في الدفع' : 'Past due'), findsWidgets);
      expect(find.textContaining('NILE-TECH · ${ar ? 'مصر' : 'Egypt'}'), findsOneWidget);
      // no employee data anywhere on the page
      expect(find.textContaining('@niletech.test'), findsNothing);
    });
  }

  testWidgets('status filter goes into the URL', (tester) async {
    await setViewSize(tester, const Size(1500, 1300));
    final (app, visited) = saApp();
    await tester.pumpWidget(app);
    await tester.pumpAndSettle();
    await tester.tap(find.text('تجربة').first);
    await tester.pumpAndSettle();
    expect(visited.last, '/sa/tenants?status=trial');
  });

  testWidgets('tenant detail: status action asks for confirmation (reason required to suspend)', (tester) async {
    await setViewSize(tester, const Size(1500, 1300));
    final id = listFixture().rows.first.id;
    await tester.pumpWidget(saApp(start: '/sa/tenants/$id').$1);
    await tester.pumpAndSettle();
    final suspended = detailFixture().tenant['status'] == 'suspended';
    final action = suspended ? 'تفعيل الشركة' : 'إيقاف الشركة';
    expect(find.text(action), findsOneWidget);
    await tester.tap(find.text(action));
    await tester.pumpAndSettle();
    final confirm = tester.widget<FilledButton>(find.descendant(of: find.byType(AlertDialog), matching: find.byType(FilledButton)));
    // a reason is required to suspend, optional to reactivate
    expect(confirm.onPressed == null, !suspended);
  });

  testWidgets('create tenant validates code and admin email', (tester) async {
    await setViewSize(tester, const Size(1500, 1300));
    await tester.pumpWidget(saApp().$1);
    await tester.pumpAndSettle();
    await tester.tap(find.text('إضافة شركة').first);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.text('إضافة شركة')));
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byType(AlertDialog), matching: find.text('مطلوب')), findsOneWidget);
  });
}
