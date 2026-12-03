import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:dashboard/features/settings/data/settings_repository.dart';
import 'package:dashboard/features/settings/presentation/sites_editor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../fakes.dart';
import '../helpers.dart';

const _sites = [
  Site(id: 'hq', tenantId: 't', branchId: 'b1', nameAr: 'المقر · القاهرة الجديدة', nameEn: 'HQ · New Cairo', lat: 30.0285, lng: 31.4913, allowedMethods: [CheckMethod.gps, CheckMethod.wifi]),
  Site(id: 'rokn', tenantId: 't', nameAr: 'رُكن ماركت · التجمع', kind: SiteKind.client, lat: 30.0074, lng: 31.47, radiusM: 150, outOfZonePolicy: OutOfZonePolicy.reject),
];

Widget sitesApp({Locale locale = const Locale('ar'), Brightness brightness = Brightness.light, bool readOnly = false, String? site}) {
  final router = GoRouter(initialLocation: site == null ? '/settings' : '/settings?site=$site', routes: [
    GoRoute(path: '/settings', builder: (_, s) => SingleChildScrollView(child: Padding(padding: const EdgeInsets.all(24), child: SitesEditor(siteId: s.uri.queryParameters['site'])))),
  ]);
  return testApp(
    Router.withConfig(config: router),
    locale: locale,
    brightness: brightness,
    overrides: [
      sessionProvider.overrideWith(() => FixedSession(readOnly ? execSession : hrSession)),
      sitesProvider.overrideWith((ref) async => _sites),
      branchesProvider.overrideWith((ref) async => const [Branch(id: 'b1', tenantId: 't', nameAr: 'المقر')]),
      tenantProvider.overrideWith((ref) async => const Tenant(id: 't', name: 'نايل تك', code: 'NILE-TECH', settings: {'geofence': {'radius_m': 100, 'accuracy_limit_m': 50}})),
    ],
  );
}

void main() {
  setUpAll(setUpTestEnv);

  for (final (locale, brightness) in variants) {
    testWidgets('geofence editor · ${locale.languageCode} · ${brightness.name}', (tester) async {
      await setViewSize(tester, const Size(1400, 1600));
      await tester.pumpWidget(sitesApp(locale: locale, brightness: brightness));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final ar = locale.languageCode == 'ar';
      expect(find.text(ar ? 'المواقع · ٢' : 'Sites · 2'), findsOneWidget);
      expect(find.text(ar ? 'نصف قطر الدائرة · ١٠٠ متر' : 'Circle radius · 100 m'), findsOneWidget);
      expect(find.text(ar ? 'الحد الأقصى لدقة الـ GPS: ±٥٠ م · المحاولة بتتسجل في الحالتين' : 'GPS accuracy limit: ±50 m · the attempt is recorded either way'), findsOneWidget);
      expect(find.text(ar ? 'Wi-Fi الشركة' : 'Company Wi-Fi'), findsOneWidget);
    });
  }

  testWidgets('radius slider updates the label and enables save', (tester) async {
    await setViewSize(tester, const Size(1400, 1600));
    await tester.pumpWidget(sitesApp());
    await tester.pumpAndSettle();
    final save = find.ancestor(of: find.text('حفظ التغييرات'), matching: find.byType(FilledButton));
    expect(tester.widget<FilledButton>(save).onPressed, isNull);
    await tester.drag(find.byType(Slider), const Offset(-200, 0)); // RTL: dragging left increases
    await tester.pumpAndSettle();
    expect(find.text('نصف قطر الدائرة · ١٠٠ متر'), findsNothing);
    expect(tester.widget<FilledButton>(save).onPressed, isNotNull);
  });

  testWidgets('selecting a client site shows its policy', (tester) async {
    await setViewSize(tester, const Size(1400, 1600));
    await tester.pumpWidget(sitesApp(site: 'rokn'));
    await tester.pumpAndSettle();
    expect(find.text('نصف قطر الدائرة · ١٥٠ متر'), findsOneWidget);
    final reject = tester.widget<RadioListTile<OutOfZonePolicy>>(find.widgetWithText(RadioListTile<OutOfZonePolicy>, 'رفض التسجيل'));
    expect(reject.value, OutOfZonePolicy.reject);
    expect(find.text('اسم العميل'), findsOneWidget);
  });

  testWidgets('executive sees the editor read-only', (tester) async {
    await setViewSize(tester, const Size(1400, 1600));
    await tester.pumpWidget(sitesApp(readOnly: true));
    await tester.pumpAndSettle();
    expect(find.text('حفظ التغييرات'), findsNothing);
    expect(find.text('+ موقع'), findsNothing);
    expect(tester.widget<Slider>(find.byType(Slider)).onChanged, isNull);
  });

  test('EWKT is lng-first', () => expect(SettingsRepository.ewkt(30.0285, 31.4913), 'SRID=4326;POINT(31.4913 30.0285)'));
}
