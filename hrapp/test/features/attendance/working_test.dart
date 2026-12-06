import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hrapp/app/app.dart' show localizationsDelegates;
import 'package:hrapp/app/routes.dart';
import 'package:hrapp/core/l10n/l10n.dart';
import 'package:hrapp/core/theme/theme.dart';
import 'package:hrapp/features/attendance/domain/today.dart';
import 'package:hrapp/features/attendance/presentation/home/home_page.dart';
import 'package:hrapp/features/attendance/presentation/home/home_providers.dart';
import 'package:hrapp/features/attendance/presentation/home/working.dart';

import '../../helpers.dart';
import 'fake_attendance_repository.dart';

/// In at 06:42Z (08:42 Cairo); now 10:00Z (12:00) → 3:18 worked, 41 % of the 8 h shift (design numbers).
final _now = DateTime.utc(2026, 12, 3, 10, 0, 10);
const _phone = Size(390, 844);
TodayEvent _ev(String kind, String result, int h, int m) =>
    TodayEvent(kind: kind, result: result, serverTime: DateTime.utc(2026, 12, 3, h, m));
final _in = _ev('in', 'accepted', 6, 42);

ProviderContainer _container(FakeAttendanceRepository repo, DateTime Function() clock) {
  final c = ProviderContainer(overrides: [...homeOverrides(repo), clockProvider.overrideWithValue(clock)]);
  addTearDown(c.dispose);
  return c;
}

Future<void> _pump(
  WidgetTester t,
  TodayContext today, {
  String lang = 'ar',
  bool dark = false,
  DateTime Function()? clock,
}) async {
  final c = _container(FakeAttendanceRepository(today: today), clock ?? () => _now);
  await pumpHr(t, const HomePage(), lang: lang, dark: dark, size: _phone, bare: true, container: c);
  await t.pump();
}

void main() {
  group('working state (state 3)', () {
    testWidgets('worked time, in + expected out, progress, check-out, shortcuts, present chip', (t) async {
      await _pump(t, sampleToday(events: [_in]));
      expect(find.text('مساء الخير يا أحمد'), findsOneWidget);
      expect(find.text('مدة العمل النهارده'), findsOneWidget);
      expect(find.text('3:18'), findsOneWidget);
      expect(find.text('حضور 08:42\nانصراف متوقع 17:00'), findsOneWidget);
      expect(find.text('تسجيل الانصراف'), findsOneWidget);
      expect(find.text('التقرير اليومي'), findsOneWidget);
      expect(find.text('بدء استراحة'), findsOneWidget);
      expect(find.text('حاضر'), findsOneWidget);
      expect(find.text('سجّلت حضور الساعة 08:42'), findsOneWidget);
      expect(find.bySemanticsLabel('مدة العمل النهارده 3 ساعة و18 دقيقة'), findsOneWidget);
      final bar = t.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator));
      expect(bar.value, closeTo(.41, .001));
      expect(bar.semanticsValue, '41');
    });

    testWidgets('English', (t) async {
      await _pump(t, sampleToday(events: [_in]), lang: 'en');
      expect(find.text('In 08:42\nExpected out 17:00'), findsOneWidget);
      expect(find.text('Check out'), findsOneWidget);
      expect(find.text('Present'), findsOneWidget);
    });

    testWidgets('timer ticks every minute; closed pairs add up', (t) async {
      var now = _now;
      // Earlier pair 06:00–06:30 already counted by the server (30 min), back in at 06:42.
      final today = TodayContext(
        workDate: DateTime.utc(2026, 12, 3),
        mode: DayMode.office,
        sites: const [hq],
        events: [_ev('in', 'accepted', 6, 0), _ev('out', 'accepted', 6, 30), _in],
        defaults: const GeofenceDefaults(),
        shift: sampleToday().shift,
        timeZone: 'Africa/Cairo',
        nameAr: 'أحمد سمير',
        workedMinutes: 30,
      );
      await _pump(t, today, clock: () => now);
      expect(find.text('3:48'), findsOneWidget);
      now = now.add(const Duration(minutes: 1));
      await t.pump(const Duration(minutes: 1));
      expect(find.text('3:49'), findsOneWidget);
      expect(find.text('حضور 08:00\nانصراف متوقع 17:00'), findsOneWidget);
    });

    testWidgets('pending exception chip', (t) async {
      await _pump(t, sampleToday(events: [_ev('in', 'pending_exception', 6, 42)]));
      expect(find.text('مستني موافقة المدير'), findsOneWidget);
      expect(find.text('حاضر'), findsNothing);
    });

    testWidgets('shortcuts say "soon" (Phase 2)', (t) async {
      await _pump(t, sampleToday(events: [_in]));
      await t.tap(find.text('بدء استراحة'));
      await t.pump();
      expect(find.text('الشاشة دي جاية قريب'), findsOneWidget);
    });

    testWidgets('check-out opens Verify for kind out', (t) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: Routes.home, builder: (_, _) => const HomePage()),
          GoRoute(path: Routes.verify, builder: (_, s) => Text('verify:${s.uri.queryParameters['type']}')),
        ],
      );
      addTearDown(router.dispose);
      t.view.physicalSize = _phone * t.view.devicePixelRatio;
      addTearDown(t.view.resetPhysicalSize);
      await t.pumpWidget(
        UncontrolledProviderScope(
          container: _container(FakeAttendanceRepository(today: sampleToday(events: [_in])), () => _now),
          child: MaterialApp.router(
            routerConfig: router,
            locale: const Locale('ar'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: localizationsDelegates,
            theme: HrTheme.light(),
          ),
        ),
      );
      await t.pump();
      await t.pump();
      await t.tap(find.text('تسجيل الانصراف'));
      await t.pumpAndSettle();
      expect(find.text('verify:out'), findsOneWidget);
    });
  });

  testWidgets('checked out: totals, out time, no check-out button', (t) async {
    final today = TodayContext(
      workDate: DateTime.utc(2026, 12, 3),
      mode: DayMode.office,
      sites: const [hq],
      events: [_in, _ev('out', 'accepted', 15, 4)],
      defaults: const GeofenceDefaults(),
      shift: sampleToday().shift,
      timeZone: 'Africa/Cairo',
      nameAr: 'أحمد سمير',
      workedMinutes: 502,
    );
    await _pump(t, today, clock: () => DateTime.utc(2026, 12, 3, 16));
    expect(find.text('8:22'), findsOneWidget);
    expect(find.text('حضور 08:42\nانصراف 17:04'), findsOneWidget);
    expect(find.text('يومك خلص. نشوفك بكرة!'), findsOneWidget);
    expect(find.text('تسجيل الانصراف'), findsNothing);
    expect(find.text('بدء استراحة'), findsNothing);
  });

  group('expectedOut', () {
    test('fixed shift end in the tenant zone', () {
      expect(expectedOut(sampleToday(events: [_in])), DateTime.utc(2026, 12, 3, 15));
    });
    test('night shift ends the next morning', () {
      final night = sampleToday(
        events: [_in],
        shift: const ShiftInfo(nameAr: 'ليلي', start: 22 * 60, end: 6 * 60),
      );
      expect(expectedOut(night), DateTime.utc(2026, 12, 4, 4));
    });
    test('flexible: first in + required minutes', () {
      final flex = sampleToday(
        events: [_in],
        shift: const ShiftInfo(nameAr: 'مرن', flexible: true, requiredMinutes: 420),
      );
      expect(expectedOut(flex), DateTime.utc(2026, 12, 3, 13, 42));
    });
  });

  group('golden — Home state 3', () {
    for (final lang in ['ar', 'en']) {
      for (final dark in [false, true]) {
        final name = 'home_working_${lang}_${dark ? 'dark' : 'light'}';
        testWidgets(name, (t) async {
          await _pump(
            t,
            sampleToday(events: [_in]),
            lang: lang,
            dark: dark,
          );
          await expectLater(find.byType(HomePage), matchesGoldenFile('goldens/$name.png'));
        });
      }
    }
  });
}
