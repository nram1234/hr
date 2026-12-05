import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/app/preferences.dart';
import 'package:hrapp/core/device/device_identity.dart';
import 'package:hrapp/core/storage/secure_store.dart';
import 'package:hrapp/features/auth/data/auth_api.dart';
import 'package:hrapp/features/auth/domain/login.dart';
import 'package:hrapp/features/auth/presentation/device_approval.dart';
import 'package:hrapp/features/auth/presentation/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../fake_auth_api.dart';
import '../../fakes.dart';
import '../../helpers.dart';

Future<({String platform, String? model, String? osVersion})> _info() async =>
    (platform: 'ios', model: 'iPhone17,1', osVersion: '18.1');

void main() {
  late FakeAuthApi api;
  late ProviderContainer container;

  Future<void> pump(WidgetTester tester, {String lang = 'ar', bool dark = false, String? lastCode}) async {
    SharedPreferences.setMockInitialValues({'company_code': ?lastCode});
    final prefs = await SharedPreferences.getInstance();
    api = FakeAuthApi();
    container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        sessionOverride(null),
        authApiProvider.overrideWithValue(api),
        deviceIdentityProvider.overrideWithValue(DeviceIdentityService(MemorySecureStore(), info: _info)),
      ],
    );
    addTearDown(container.dispose);
    await pumpHr(
      tester,
      const LoginPage(),
      lang: lang,
      dark: dark,
      size: const Size(390, 900),
      bare: true,
      container: container,
    );
  }

  Future<void> fill(WidgetTester tester, {String code = 'NILE-TECH', String id = 'ahmed.samir@niletech.test'}) async {
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), code);
    await tester.enterText(fields.at(1), id);
    await tester.enterText(fields.at(2), 'secret-pw');
  }

  Future<void> submit(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  for (final (lang, dark) in [('ar', false), ('ar', true), ('en', false), ('en', true)]) {
    testWidgets('renders the design copy ($lang, ${dark ? 'dark' : 'light'})', (tester) async {
      await pump(tester, lang: lang, dark: dark);
      final ar = lang == 'ar';
      expect(find.text(ar ? 'أهلًا بيك' : 'Welcome'), findsOneWidget);
      expect(find.text(ar ? 'كود الشركة' : 'Company code'), findsOneWidget);
      expect(find.text(ar ? 'البريد أو رقم الموبايل' : 'Email or mobile number'), findsOneWidget);
      expect(find.text(ar ? 'دخول' : 'Sign in'), findsOneWidget);
      expect(find.text(ar ? 'English' : 'العربية'), findsOneWidget);
      expect(find.textContaining(ar ? 'موافقة الـ HR' : 'HR approval'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('required fields are validated before calling the server', (tester) async {
    await pump(tester);
    await submit(tester, 'دخول');
    expect(find.text('مطلوب'), findsNWidgets(3));
    expect(api.calls, isEmpty);
  });

  testWidgets('show / hide password', (tester) async {
    await pump(tester);
    EditableText pw() => tester.widget<EditableText>(find.byType(EditableText).at(2));
    expect(pw().obscureText, isTrue);
    await tester.tap(find.byTooltip('إظهار كلمة المرور'));
    await tester.pump();
    expect(pw().obscureText, isFalse);
    expect(find.byTooltip('إخفاء كلمة المرور'), findsOneWidget);
  });

  testWidgets('success signs in and binds the device; last code is pre-filled next time', (tester) async {
    await pump(tester, lastCode: 'NILE-TECH');
    expect(find.text('NILE-TECH'), findsOneWidget);
    await fill(tester);
    await submit(tester, 'دخول');
    expect(api.calls, ['tenant:NILE-TECH', 'signIn', 'bind']);
    expect(api.boundDevice!.platform, 'ios');
    expect(container.read(deviceApprovalPendingProvider), isFalse);
  });

  testWidgets('unknown company code shows the error', (tester) async {
    await pump(tester);
    await fill(tester, code: 'XYZ');
    await submit(tester, 'دخول');
    expect(find.text('كود الشركة ده مش موجود. اتأكد منه مع الـ HR.'), findsOneWidget);
    expect(api.calls, ['tenant:XYZ']);
  });

  testWidgets('wrong password shows the error (en)', (tester) async {
    await pump(tester, lang: 'en');
    api.signInError = const AuthException('Invalid login credentials', code: 'invalid_credentials');
    await fill(tester);
    await submit(tester, 'Sign in');
    expect(find.text('The email, mobile number or password is wrong.'), findsOneWidget);
  });

  testWidgets('new phone → "needs HR approval" state is set', (tester) async {
    await pump(tester);
    api.bindStatus = 'pending_approval';
    await fill(tester);
    await submit(tester, 'دخول');
    expect(container.read(deviceApprovalPendingProvider), isTrue);
    await pumpHr(tester, const DeviceApprovalBanner());
    expect(find.text('جهازك محتاج موافقة الـ HR'), findsOneWidget);
  });

  testWidgets('language switch flips the app language', (tester) async {
    await pump(tester);
    await tester.tap(find.text('English'));
    await tester.pump();
    expect(container.read(localeProvider).languageCode, 'en');
  });

  testWidgets('forgot password sends the reset link and never reveals if the email exists', (tester) async {
    await pump(tester);
    await tester.enterText(find.byType(TextFormField).at(1), 'Ahmed.Samir@niletech.test');
    await tester.tap(find.text('نسيت كلمة المرور؟'));
    await tester.pumpAndSettle();
    // pre-filled from the identifier field (field + sheet)
    expect(find.text('Ahmed.Samir@niletech.test'), findsNWidgets(2));
    await tester.tap(find.text('ابعت اللينك'));
    await tester.pumpAndSettle();
    expect(api.calls, ['reset:ahmed.samir@niletech.test']);
    expect(find.text('لو البريد ده مسجّل، هيوصلك لينك في دقايق.'), findsOneWidget);
  });

  test('loginServiceProvider is wired to the overridable API', () {
    final c = ProviderContainer(overrides: [authApiProvider.overrideWithValue(FakeAuthApi())]);
    addTearDown(c.dispose);
    expect(c.read(authApiProvider), isA<FakeAuthApi>());
    expect(parseIdentifier('x@y.z').email, 'x@y.z');
  });
}
