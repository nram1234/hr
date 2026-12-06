import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/device/device_identity.dart';
import 'package:hrapp/core/failures/failure.dart';
import 'package:hrapp/core/location/location_service.dart';
import 'package:hrapp/core/models/models.dart';
import 'package:hrapp/features/attendance/domain/today.dart';
import 'package:hrapp/features/attendance/presentation/check_flow.dart';
import 'package:hrapp/features/attendance/presentation/home/home_page.dart';
import 'package:hrapp/features/attendance/presentation/home/home_providers.dart';

import '../../helpers.dart';
import 'fake_attendance_repository.dart';

final _now = DateTime.utc(2026, 12, 3, 6, 42, 10);
const _phone = Size(390, 844);

LastCheck _outside({double north = 380, OutOfZonePolicy policy = OutOfZonePolicy.exception}) {
  final fix = fixNorthOfHq(north);
  return LastCheck(
    fix: fix,
    assessment: assess(
      lat: fix.lat,
      lng: fix.lng,
      accuracyM: fix.accuracyM,
      sites: const [hq],
      mode: DayMode.office,
      defaults: GeofenceDefaults(policy: policy),
    ),
  );
}

Future<ProviderContainer> _pump(
  WidgetTester t, {
  FakeAttendanceRepository? repo,
  FakeLocationService? location,
  LastCheck? last,
  String lang = 'ar',
  bool dark = false,
}) async {
  final c = ProviderContainer(
    overrides: [
      ...homeOverrides(repo),
      clockProvider.overrideWithValue(() => _now),
      if (location != null) locationServiceProvider.overrideWithValue(location),
    ],
  );
  addTearDown(c.dispose);
  c.read(lastCheckProvider.notifier).set(last ?? _outside());
  await pumpHr(t, const HomePage(), lang: lang, dark: dark, size: _phone, bare: true, container: c);
  await t.pump();
  return c;
}

void main() {
  testWidgets('outside: disabled button, distance alert, chip, request button', (t) async {
    await _pump(t);
    expect(find.text('غير متاح الآن'), findsOneWidget);
    expect(find.text('اضغط لتسجيل الحضور'), findsNothing);
    expect(find.text('خارج النطاق'), findsOneWidget);
    expect(find.text('على بعد 380 متر من مركز الدائرة'), findsOneWidget);
    expect(
      find.text('إنت على بعد 380 متر من المقر. قرّب لحد 100 متر عشان الحضور يتفعّل، أو اطلب تسجيل استثنائي.'),
      findsOneWidget,
    );
    expect(find.text('اطلب تسجيلًا استثنائيًا'), findsOneWidget);
    expect(find.text('حدّث موقعي'), findsOneWidget);
  });

  testWidgets('policy reject: no exception request', (t) async {
    await _pump(t, last: _outside(policy: OutOfZonePolicy.reject));
    expect(find.text('اطلب تسجيلًا استثنائيًا'), findsNothing);
    expect(find.textContaining('الشركة مش بتسمح'), findsOneWidget);
  });

  testWidgets('remote day ignores an outside reading', (t) async {
    await _pump(
      t,
      repo: FakeAttendanceRepository(
        today: sampleToday(mode: DayMode.remote, sites: const []),
      ),
    );
    expect(find.text('اضغط لتسجيل الحضور'), findsOneWidget);
  });

  group('exception sheet', () {
    Future<void> openSheet(WidgetTester t) async {
      await t.tap(find.text('اطلب تسجيلًا استثنائيًا'));
      await t.pumpAndSettle();
      expect(find.text('طلب تسجيل استثنائي'), findsOneWidget);
    }

    testWidgets('reason is required', (t) async {
      final repo = FakeAttendanceRepository();
      await _pump(t, repo: repo, location: FakeLocationService(Ok(fixNorthOfHq(380))));
      await openSheet(t);
      await t.tap(find.text('ابعت الطلب'));
      await t.pump();
      expect(find.text('اكتب السبب (5 حروف على الأقل).'), findsOneWidget);
      expect(repo.checks, isEmpty);
    });

    testWidgets('quick reason → fresh reading → sends exception_reason → pending, back to Home', (t) async {
      final repo = FakeAttendanceRepository()
        ..nextCheck = Ok(CheckReceipt.fromJson(receiptJson(result: 'pending_exception')));
      final location = FakeLocationService(Ok(fixNorthOfHq(390)));
      final c = await _pump(t, repo: repo, location: location);
      await openSheet(t);
      await t.tap(find.text('زيارة عميل'));
      await t.pump();
      // Server will now report a pending in-event → Home shows the checked-in note.
      repo.todayValue = sampleToday(
        events: [TodayEvent(kind: 'in', result: 'pending_exception', serverTime: DateTime.utc(2026, 12, 3, 6, 42))],
      );
      await t.tap(find.text('ابعت الطلب'));
      await t.pumpAndSettle();

      expect(location.reads, 1);
      expect(repo.checks, hasLength(1));
      final params = repo.checks.single.toParams(const DeviceIdentity(hash: 'h', platform: 'android'));
      expect(params['p_exception_reason'], 'زيارة عميل');
      expect(params['p_kind'], 'in');
      expect(params['p_lat'], closeTo(hq.lat + 390 / 111195, 1e-9));
      expect(find.text('طلب تسجيل استثنائي'), findsNothing);
      expect(find.text('اتبعت طلبك لمديرك. هيوصلك إشعار بالقرار.'), findsOneWidget);
      expect(c.read(lastReceiptProvider)?.result, EventResult.pendingException);
      expect(c.read(lastCheckProvider), isNull);
      // Home is now in the working state, awaiting the manager, with the receipt's distance.
      expect(find.text('مستني موافقة المدير'), findsOneWidget);
      expect(find.text('على بعد 380 متر · دقة GPS ±8 م'), findsOneWidget);
      expect(find.text('تسجيل الانصراف'), findsOneWidget);
    });

    testWidgets('server reject stays in the sheet with the reason message', (t) async {
      final repo = FakeAttendanceRepository()
        ..nextCheck = Ok(CheckReceipt.fromJson(receiptJson(result: 'rejected', reason: 'mock_location')));
      await _pump(t, repo: repo, location: FakeLocationService(Ok(fixNorthOfHq(380))));
      await openSheet(t);
      await t.enterText(find.byType(TextFormField), 'اجتماع عند العميل');
      await t.tap(find.text('ابعت الطلب'));
      await t.pumpAndSettle();
      expect(find.text('طلب تسجيل استثنائي'), findsOneWidget);
      expect(find.textContaining('الموقع شكله متغيّر'), findsOneWidget);
    });

    testWidgets('location failure: nothing sent, message shown', (t) async {
      final repo = FakeAttendanceRepository();
      await _pump(t, repo: repo, location: FakeLocationService(const Err(DeviceFailure('location_service_off'))));
      await openSheet(t);
      await t.enterText(find.byType(TextFormField), 'زيارة عميل');
      await t.tap(find.text('ابعت الطلب'));
      await t.pumpAndSettle();
      expect(repo.checks, isEmpty);
      expect(find.text('الموقع مقفول في الموبايل. افتحه وجرّب تاني.'), findsOneWidget);
    });

    testWidgets('network error message', (t) async {
      final repo = FakeAttendanceRepository()..nextCheck = const Err(NetworkFailure());
      await _pump(t, repo: repo, location: FakeLocationService(Ok(fixNorthOfHq(380))));
      await openSheet(t);
      await t.enterText(find.byType(TextFormField), 'زيارة عميل');
      await t.tap(find.text('ابعت الطلب'));
      await t.pumpAndSettle();
      expect(find.text('مفيش إنترنت. اتأكد من الاتصال وجرّب تاني.'), findsOneWidget);
    });
  });

  group('golden — Home state 2', () {
    for (final lang in ['ar', 'en']) {
      for (final dark in [false, true]) {
        final name = 'home_outside_${lang}_${dark ? 'dark' : 'light'}';
        testWidgets(name, (t) async {
          await _pump(t, lang: lang, dark: dark);
          await expectLater(find.byType(HomePage), matchesGoldenFile('goldens/$name.png'));
        });
      }
    }
  });
}
