import 'package:dashboard/app/preferences.dart';
import 'package:dashboard/features/auth/data/auth_repository.dart';
import 'package:dashboard/features/auth/presentation/login_page.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fakes.dart';
import '../helpers.dart';

void main() {
  setUpAll(setUpTestEnv);

  Future<(FakeAuthRepository, ProviderContainer)> pump(WidgetTester tester, {Locale locale = const Locale('ar')}) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final repo = FakeAuthRepository();
    await setViewSize(tester, const Size(1200, 900));
    await tester.pumpWidget(testApp(
      const LoginPage(),
      locale: locale,
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs), authRepositoryProvider.overrideWithValue(repo)],
    ));
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(tester.element(find.byType(LoginPage)));
    return (repo, container);
  }

  Future<void> fill(WidgetTester tester, String code, String email, String password) async {
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), code);
    await tester.enterText(fields.at(1), email);
    await tester.enterText(fields.at(2), password);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
  }

  testWidgets('required fields are validated', (tester) async {
    await pump(tester);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(find.text('مطلوب'), findsNWidgets(3));
  });

  testWidgets('unknown company code shows the Arabic error', (tester) async {
    await pump(tester);
    await fill(tester, 'NOPE', 'hala@x.test', 'secret123');
    expect(find.text('كود الشركة ده مش موجود أو الشركة موقوفة.'), findsOneWidget);
  });

  testWidgets('wrong password (English)', (tester) async {
    await pump(tester, locale: const Locale('en'));
    await fill(tester, 'nile-tech', 'hala@x.test', 'nope');
    expect(find.text('Wrong email or password.'), findsOneWidget);
  });

  testWidgets('success stores the session and remembers the company code', (tester) async {
    final (_, container) = await pump(tester);
    await fill(tester, 'nile-tech', 'hala@x.test', 'secret123');
    expect(container.read(sessionProvider)?.isHr, isTrue);
    expect(container.read(sharedPreferencesProvider).getString('last_company_code'), 'NILE-TECH');
  });

  testWidgets('password visibility toggle', (tester) async {
    await pump(tester);
    expect(find.byTooltip('إظهار كلمة السر'), findsOneWidget);
    await tester.tap(find.byTooltip('إظهار كلمة السر'));
    await tester.pump();
    expect(find.byTooltip('إخفاء كلمة السر'), findsOneWidget);
  });
}
