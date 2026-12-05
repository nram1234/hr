import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/app/app.dart';
import 'package:hrapp/app/preferences.dart';
import 'package:hrapp/app/router.dart';
import 'package:hrapp/app/routes.dart';
import 'package:hrapp/app/shell/hr_tab_bar.dart';
import 'package:hrapp/features/auth/domain/session.dart';
import 'package:hrapp/features/auth/presentation/session_provider.dart';
import 'package:hrapp/features/onboarding/consent_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';
import 'features/attendance/fake_attendance_repository.dart';

const accepted = ConsentState.accepted;

Finder tab(String label) => find.descendant(of: find.byType(HrTabBar), matching: find.text(label));

void main() {
  group('redirectFor', () {
    test('signed out → login; login stays', () {
      expect(redirectFor(null, accepted, Routes.home), Routes.login);
      expect(redirectFor(null, accepted, Routes.approvals), Routes.login);
      expect(redirectFor(null, accepted, Routes.login), isNull);
    });

    test('no tenant claims → no-access', () {
      expect(redirectFor(noTenantSession, accepted, Routes.home), Routes.noAccess);
      expect(redirectFor(noTenantSession, accepted, Routes.noAccess), isNull);
    });

    test('consent asked once after sign-in; "not now" lets the user in', () {
      expect(redirectFor(employeeSession, ConsentState.undecided, Routes.home), Routes.consent);
      expect(redirectFor(employeeSession, ConsentState.undecided, Routes.consent), isNull);
      expect(redirectFor(employeeSession, ConsentState.deferred, Routes.home), isNull);
      expect(redirectFor(employeeSession, accepted, Routes.consent), Routes.home);
    });

    test('signed in users leave login; manager routes need a manager role', () {
      expect(redirectFor(employeeSession, accepted, Routes.login), Routes.home);
      expect(redirectFor(employeeSession, accepted, Routes.team), Routes.home);
      expect(redirectFor(employeeSession, accepted, Routes.approvals), Routes.home);
      expect(redirectFor(managerSession, accepted, Routes.team), isNull);
      expect(redirectFor(managerSession, accepted, Routes.approvals), isNull);
      expect(redirectFor(employeeSession, accepted, Routes.leaves), isNull);
    });
  });

  Future<ProviderContainer> pumpApp(WidgetTester tester, {AppSession? session, String consent = 'v1:accepted'}) async {
    SharedPreferences.setMockInitialValues({
      for (final s in [employeeSession, managerSession]) ConsentController.keyFor(s.userId): consent,
    });
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        sessionOverride(session),
        consentRepoOverride(FakeConsentRepository()),
        ...homeOverrides(),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const HrApp()));
    await tester.pumpAndSettle();
    return container;
  }

  String location(ProviderContainer c) => c.read(routerProvider).routerDelegate.currentConfiguration.uri.path;

  testWidgets('unauthenticated → /login', (tester) async {
    final c = await pumpApp(tester);
    expect(location(c), Routes.login);
    expect(find.text('أهلًا بيك'), findsOneWidget);
  });

  testWidgets('employee sees 4 tabs, no team tab; manager sees "فريقي"', (tester) async {
    final c = await pumpApp(tester, session: employeeSession);
    expect(location(c), Routes.home);
    for (final t in ['الرئيسية', 'الحضور', 'الإجازات', 'حسابي']) {
      expect(tab(t), findsOneWidget);
    }
    expect(tab('فريقي'), findsNothing);

    (c.read(sessionProvider.notifier) as FakeSession).set(managerSession);
    await tester.pumpAndSettle();
    expect(tab('فريقي'), findsOneWidget);
    await tester.tap(tab('فريقي'));
    await tester.pumpAndSettle();
    expect(location(c), Routes.team);
    expect(find.text('فريقي النهارده'), findsOneWidget);
  });

  testWidgets('tab tap navigates; sign-out returns to login', (tester) async {
    final c = await pumpApp(tester, session: employeeSession);
    await tester.tap(tab('الإجازات'));
    await tester.pumpAndSettle();
    expect(location(c), Routes.leaves);
    expect(
      tester.getSemantics(tab('الإجازات')),
      isSemantics(isSelected: true, hasSelectedState: true, isButton: true, label: 'الإجازات', hasTapAction: true),
    );
    (c.read(sessionProvider.notifier) as FakeSession).set(null);
    await tester.pumpAndSettle();
    expect(location(c), Routes.login);
  });

  testWidgets('first sign-in without consent → consent screen', (tester) async {
    final c = await pumpApp(tester, session: employeeSession, consent: '');
    expect(location(c), Routes.consent);
    await c.read(consentProvider.notifier).defer();
    await tester.pumpAndSettle();
    expect(location(c), Routes.home);
  });

  testWidgets('English: tabs flip to LTR order', (tester) async {
    SharedPreferences.setMockInitialValues({
      ConsentController.keyFor(employeeSession.userId): 'v1:accepted',
      LocaleController.key: 'en',
    });
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          sessionOverride(employeeSession),
          consentRepoOverride(FakeConsentRepository()),
          ...homeOverrides(),
        ],
        child: const HrApp(),
      ),
    );
    await tester.pumpAndSettle();
    final home = tester.getCenter(tab('Home'));
    final profile = tester.getCenter(tab('Profile'));
    expect(home.dx, lessThan(profile.dx));
    expect(find.byType(Directionality), findsWidgets);
  });
}
