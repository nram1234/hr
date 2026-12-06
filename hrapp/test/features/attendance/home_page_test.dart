import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hrapp/app/app.dart' show localizationsDelegates;
import 'package:hrapp/app/routes.dart';
import 'package:hrapp/core/connectivity/connectivity.dart';
import 'package:hrapp/core/failures/failure.dart';
import 'package:hrapp/core/l10n/l10n.dart';
import 'package:hrapp/core/location/location_permission.dart';
import 'package:hrapp/core/location/location_service.dart';
import 'package:hrapp/core/theme/theme.dart';
import 'package:hrapp/features/attendance/data/attendance_repository.dart';
import 'package:hrapp/features/attendance/domain/today.dart';
import 'package:hrapp/features/attendance/presentation/home/home_page.dart';
import 'package:hrapp/features/attendance/presentation/home/home_providers.dart';

import '../../helpers.dart';
import 'fake_attendance_repository.dart';

/// 06:42 UTC = 08:42 in Cairo — 18 minutes before the 09:00 shift (the design's numbers).
final _now = DateTime.utc(2026, 12, 3, 6, 42, 10);
const _phone = Size(390, 844);

ProviderContainer _container(FakeAttendanceRepository repo, {LastCheck? last}) {
  final c = ProviderContainer(
    overrides: [
      attendanceRepositoryProvider.overrideWithValue(repo),
      clockProvider.overrideWithValue(() => _now),
      isOnlineProvider.overrideWith((_) => Stream.value(true)),
      // Home must never touch location (D7) — building either provider fails the test.
      locationServiceProvider.overrideWith((_) => throw StateError('Home read location')),
      locationPermissionProvider.overrideWith((_) => throw StateError('Home asked for location')),
    ],
  );
  if (last != null) c.read(lastCheckProvider.notifier).set(last);
  addTearDown(c.dispose);
  return c;
}

Future<void> _pump(
  WidgetTester t,
  FakeAttendanceRepository repo, {
  String lang = 'ar',
  bool dark = false,
  LastCheck? last,
}) async {
  await pumpHr(
    t,
    const HomePage(),
    lang: lang,
    dark: dark,
    size: _phone,
    bare: true,
    container: _container(repo, last: last),
  );
  await t.pump();
}

void main() {
  group('inside-zone state (state 1)', () {
    testWidgets('greeting, date + shift, live time, minutes to start', (t) async {
      await _pump(t, FakeAttendanceRepository());
      expect(find.text('صباح الخير يا أحمد'), findsOneWidget);
      expect(find.text('الخميس 3 ديسمبر · وردية الصباح · 09:00\u00A0\u2060–\u2060\u00A017:00'), findsOneWidget);
      expect(find.text('08:42'), findsOneWidget);
      expect(find.text('اضغط لتسجيل الحضور'), findsOneWidget);
      expect(find.text('فاضل 18 دقيقة على بداية الوردية'), findsOneWidget);
      expect(find.text('مقر الشركة، القاهرة الجديدة'), findsOneWidget);
      // No press yet → no location, no inside/outside claim.
      expect(find.text('بنحدد موقعك بس لما تضغط تسجيل الحضور'), findsOneWidget);
      expect(find.text('داخل النطاق'), findsNothing);
    });

    testWidgets('English', (t) async {
      await _pump(t, FakeAttendanceRepository(), lang: 'en');
      expect(find.text('Good morning, Ahmed'), findsOneWidget);
      expect(find.text('18 minutes until your shift starts'), findsOneWidget);
      expect(find.text('HQ, New Cairo'), findsOneWidget);
    });

    testWidgets('after a press: distance, accuracy and inside chip', (t) async {
      final fix = LocationFix(lat: hq.lat + .00038, lng: hq.lng, accuracyM: 8, isMocked: false, capturedAt: _now);
      final a = assess(
        lat: fix.lat,
        lng: fix.lng,
        accuracyM: fix.accuracyM,
        sites: const [hq],
        mode: DayMode.office,
        defaults: const GeofenceDefaults(),
      );
      await _pump(
        t,
        FakeAttendanceRepository(),
        last: LastCheck(fix: fix, assessment: a),
      );
      expect(find.text('على بعد 42 متر · دقة GPS ±8 م'), findsOneWidget);
      expect(find.text('داخل النطاق'), findsOneWidget);
      expect(find.text('موقعك'), findsOneWidget);
    });

    testWidgets('button is announced and opens Verify', (t) async {
      final repo = FakeAttendanceRepository();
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
          container: _container(repo),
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
      expect(find.bySemanticsLabel('سجّل حضورك الآن'), findsOneWidget);
      await t.tap(find.text('08:42'));
      await t.pumpAndSettle();
      expect(find.text('verify:in'), findsOneWidget);
    });

    testWidgets('clock ticks at the minute boundary', (t) async {
      var now = _now;
      final c = ProviderContainer(
        overrides: [
          attendanceRepositoryProvider.overrideWithValue(FakeAttendanceRepository()),
          clockProvider.overrideWithValue(() => now),
          isOnlineProvider.overrideWith((_) => Stream.value(true)),
        ],
      );
      addTearDown(c.dispose);
      await pumpHr(t, const HomePage(), size: _phone, bare: true, container: c);
      await t.pump();
      expect(find.text('08:42'), findsOneWidget);
      now = now.add(const Duration(seconds: 50));
      await t.pump(const Duration(seconds: 50));
      expect(find.text('08:43'), findsOneWidget);
      expect(find.text('فاضل 17 دقيقة على بداية الوردية'), findsOneWidget);
    });
  });

  test('durations: minutes under an hour, hours + minutes after (Arabic plurals)', () {
    final ar = lookupAppLocalizations(const Locale('ar'));
    final en = lookupAppLocalizations(const Locale('en'));
    expect(ar.homeTimeToStart(duration(ar, 18)), 'فاضل 18 دقيقة على بداية الوردية');
    expect(ar.homeTimeToStart(duration(ar, 273)), 'فاضل 4 ساعات و33 دقيقة على بداية الوردية');
    expect(duration(ar, 60), 'ساعة');
    expect(duration(ar, 120), 'ساعتين');
    expect(duration(ar, 62), 'ساعة ودقيقتين');
    expect(duration(ar, 11 * 60 + 5), '11 ساعة و5 دقايق');
    expect(en.homeTimeToStart(duration(en, 273)), '4 hours 33 minutes until your shift starts');
  });

  testWidgets('shift already started', (t) async {
    final repo = FakeAttendanceRepository(
      today: sampleToday(shift: const ShiftInfo(nameAr: 'مبكرة', start: 480, end: 960)),
    );
    await _pump(t, repo);
    expect(find.text('الوردية بدأت من 42 دقيقة'), findsOneWidget);
  });

  testWidgets('remote day: no circle, remote chip', (t) async {
    await _pump(
      t,
      FakeAttendanceRepository(
        today: sampleToday(mode: DayMode.remote, sites: const []),
      ),
    );
    expect(find.text('يوم شغل من البيت'), findsNWidgets(2)); // title + chip
    expect(find.text('اضغط لتسجيل الحضور'), findsOneWidget);
  });

  testWidgets('office day without a site', (t) async {
    await _pump(t, FakeAttendanceRepository(today: sampleToday(sites: const [])));
    expect(find.text('مفيش موقع شغل متحدد'), findsOneWidget);
  });

  testWidgets('already checked in / checked out', (t) async {
    final inEv = TodayEvent(kind: 'in', result: 'accepted', serverTime: DateTime.utc(2026, 12, 3, 6, 30));
    await _pump(t, FakeAttendanceRepository(today: sampleToday(events: [inEv])));
    expect(find.text('اضغط لتسجيل الحضور'), findsNothing);
    expect(find.textContaining('سجّلت حضور الساعة'), findsOneWidget);
  });

  testWidgets('error → retry reloads', (t) async {
    final repo = FakeAttendanceRepository(todayFailure: const NetworkFailure());
    await _pump(t, repo);
    expect(find.text('اضغط لتسجيل الحضور'), findsNothing);
    repo.todayFailure = null;
    await t.tap(find.text('حاول تاني'));
    await t.pump();
    await t.pump();
    expect(find.text('اضغط لتسجيل الحضور'), findsOneWidget);
    expect(repo.todayCalls, 2);
  });

  group('golden — Home state 1', () {
    for (final lang in ['ar', 'en']) {
      for (final dark in [false, true]) {
        final name = 'home_inside_${lang}_${dark ? 'dark' : 'light'}';
        testWidgets(name, (t) async {
          await _pump(t, FakeAttendanceRepository(), lang: lang, dark: dark);
          await expectLater(find.byType(HomePage), matchesGoldenFile('goldens/$name.png'));
        });
      }
    }
  });
}
