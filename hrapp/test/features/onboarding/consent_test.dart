import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/app/preferences.dart';
import 'package:hrapp/core/device/device_identity.dart';
import 'package:hrapp/core/location/location_permission.dart';
import 'package:hrapp/core/storage/secure_store.dart';
import 'package:hrapp/features/auth/presentation/session_provider.dart';
import 'package:hrapp/features/onboarding/consent_provider.dart';
import 'package:hrapp/features/onboarding/location_consent_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../fakes.dart';
import '../../helpers.dart';

class FakePermission implements LocationPermissionGateway {
  int requests = 0;
  LocationAccess result = LocationAccess.granted;

  @override
  Future<LocationAccess> current() async => LocationAccess.denied;

  @override
  Future<LocationAccess> request() async {
    requests++;
    return result;
  }

  @override
  Future<void> openSettings() async {}
}

Future<({String platform, String? model, String? osVersion})> _info() async =>
    (platform: 'android', model: 'm', osVersion: '13');

void main() {
  late FakePermission permission;
  late FakeConsentRepository repo;

  Future<ProviderContainer> container({Map<String, Object> prefs = const {}}) async {
    SharedPreferences.setMockInitialValues(prefs);
    final p = await SharedPreferences.getInstance();
    permission = FakePermission();
    repo = FakeConsentRepository();
    final c = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(p),
        sessionOverride(employeeSession),
        consentRepoOverride(repo),
        locationPermissionProvider.overrideWithValue(permission),
        deviceIdentityProvider.overrideWithValue(DeviceIdentityService(MemorySecureStore(), info: _info)),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  Future<ProviderContainer> pumpPage(WidgetTester tester, {String lang = 'ar', bool dark = false}) async {
    final c = await container();
    await pumpHr(tester, const LocationConsentPage(), lang: lang, dark: dark, bare: true, container: c);
    return c;
  }

  testWidgets('OS location prompt is NOT requested before the user accepts', (tester) async {
    final c = await pumpPage(tester);
    expect(find.text('بنستخدم موقعك لحظة التسجيل بس'), findsOneWidget);
    expect(find.text('إمتى؟'), findsOneWidget);
    expect(find.text('مين يشوفه؟'), findsOneWidget);
    expect(permission.requests, 0);
    expect(c.read(consentProvider), ConsentState.undecided);

    await tester.tap(find.text('موافق، اسمح بالموقع'));
    await tester.pumpAndSettle();
    expect(permission.requests, 1);
    expect(c.read(consentProvider), ConsentState.accepted);
    expect(repo.accepted.single, (version: consentTextVersion, platform: 'android'));
  });

  testWidgets('"مش دلوقتي" continues without asking the OS', (tester) async {
    final c = await pumpPage(tester);
    await tester.tap(find.text('مش دلوقتي'));
    await tester.pumpAndSettle();
    expect(permission.requests, 0);
    expect(c.read(consentProvider), ConsentState.deferred);
    expect(repo.accepted, isEmpty);
  });

  testWidgets('privacy policy sheet', (tester) async {
    await pumpPage(tester);
    await tester.tap(find.text('اقرأ سياسة الخصوصية الكاملة'));
    await tester.pumpAndSettle();
    expect(find.text('الخصوصية وبيانات الموقع'), findsOneWidget);
    expect(find.textContaining('90 يوم'), findsWidgets);
  });

  for (final dark in [false, true]) {
    testWidgets('English renders (${dark ? 'dark' : 'light'})', (tester) async {
      await pumpPage(tester, lang: 'en', dark: dark);
      expect(find.text('We use your location only when you check in'), findsOneWidget);
      expect(find.text('Not now'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  test('answer is stored per user; another user on the same phone is asked again', () async {
    final c = await container();
    await c.read(consentProvider.notifier).defer();
    expect(c.read(sharedPreferencesProvider).getString(ConsentController.keyFor('u-emp')), 'v1:deferred');
    (c.read(sessionProvider.notifier) as FakeSession).set(managerSession);
    expect(c.read(consentProvider), ConsentState.undecided);
  });

  test('accepted on another phone (server row) → not asked again', () async {
    SharedPreferences.setMockInitialValues({});
    final p = await SharedPreferences.getInstance();
    final r = FakeConsentRepository()..serverAccepted = true;
    final c = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(p),
        sessionOverride(employeeSession),
        consentRepoOverride(r),
      ],
    );
    addTearDown(c.dispose);
    expect(c.read(consentProvider), ConsentState.undecided);
    await Future<void>.delayed(Duration.zero);
    expect(c.read(consentProvider), ConsentState.accepted);
  });

  test('offline accept is kept locally and synced on the next start', () async {
    final c = await container();
    repo.acceptError = Exception('offline');
    await c.read(consentProvider.notifier).accept();
    await Future<void>.delayed(Duration.zero);
    final prefs = c.read(sharedPreferencesProvider);
    expect(c.read(consentProvider), ConsentState.accepted);
    expect(prefs.getBool(ConsentController.unsyncedKeyFor('u-emp')), isTrue);

    repo.acceptError = null;
    c.invalidate(consentProvider); // next app start
    expect(c.read(consentProvider), ConsentState.accepted);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(repo.accepted, hasLength(1));
    expect(prefs.getBool(ConsentController.unsyncedKeyFor('u-emp')), isNull);
  });
}
