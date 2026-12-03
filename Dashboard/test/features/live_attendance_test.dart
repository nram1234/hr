import 'package:dashboard/core/data/reference_data.dart';
import 'package:dashboard/core/models/models.dart';
import 'package:dashboard/features/attendance/data/live_attendance.dart';
import 'package:dashboard/features/attendance/presentation/attendance_page.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';
import '../helpers.dart';

final _now = DateTime.now();
AttendanceEvent ev(String id, String emp, int h, int m, {EventResult result = EventResult.accepted, String? site = 'hq', double? d = 42, bool mock = false, bool late = false, String? reason}) =>
    AttendanceEvent(
      id: id, tenantId: 't', employeeId: emp, kind: 'in', workDate: _now,
      serverTime: DateTime(_now.year, _now.month, _now.day, h, m), result: result, siteId: site, distanceM: d, isMock: mock,
      uploadedLate: late, capturedOfflineAt: late ? DateTime(_now.year, _now.month, _now.day, 8, 55) : null, rejectReason: reason,
    );

class FakeLiveSource implements LiveBoardSource {
  final List<AttendanceEvent> events = [
    ev('1', 'ahmed', 8, 42),
    ev('2', 'karim', 9, 21),
    ev('3', 'mona', 9, 47, result: EventResult.pendingException, site: 'rokn', d: 380),
    ev('4', 'youssef', 8, 50, result: EventResult.rejected, mock: true, reason: 'mock_location'),
    ev('5', 'sherif', 9, 12, late: true),
    ev('6', 'nour', 8, 58, site: null, d: null),
  ];
  int loads = 0;
  int subscriptions = 0;
  int disposed = 0;
  void Function()? trigger;

  @override
  Future<LiveBoard> load(DateTime day) async {
    loads++;
    return LiveBoard(
      events: [...events]..sort((a, b) => b.serverTime.compareTo(a.serverTime)),
      locations: {for (final e in events) e.id: AttendanceLocation(id: e.id, employeeId: e.employeeId, kind: 'in', workDate: _now, serverTime: e.serverTime, result: e.result, lat: 30.0287, lng: 31.4915)},
      dayStatus: const {'karim': DayStatus.late},
      updatedAt: DateTime.now(),
    );
  }

  @override
  void Function() subscribe(String tenantId, void Function() onChange) {
    subscriptions++;
    trigger = onChange;
    return () => disposed++;
  }
}

Widget liveApp(FakeLiveSource source, {Locale locale = const Locale('ar'), Brightness brightness = Brightness.light}) => testApp(
      const SingleChildScrollView(child: Padding(padding: EdgeInsets.all(24), child: LiveTab(onSite: _noop))),
      locale: locale,
      brightness: brightness,
      overrides: [
        sessionProvider.overrideWith(() => FixedSession(hrSession)),
        liveBoardSourceProvider.overrideWithValue(source),
        sitesProvider.overrideWith((ref) async => const [
              Site(id: 'hq', tenantId: 't', nameAr: 'المقر', nameEn: 'HQ', lat: 30.0285, lng: 31.4913),
              Site(id: 'rokn', tenantId: 't', nameAr: 'رُكن ماركت', kind: SiteKind.client, lat: 30.0074, lng: 31.47, radiusM: 150),
            ]),
        directoryProvider.overrideWith((ref) async => const [
              DirectoryEntry(id: 'ahmed', tenantId: 't', fullNameAr: 'أحمد سمير', fullNameEn: 'Ahmed Samir'),
              DirectoryEntry(id: 'karim', tenantId: 't', fullNameAr: 'كريم مجدي'),
              DirectoryEntry(id: 'mona', tenantId: 't', fullNameAr: 'منى خالد'),
              DirectoryEntry(id: 'youssef', tenantId: 't', fullNameAr: 'يوسف عبدالله'),
              DirectoryEntry(id: 'sherif', tenantId: 't', fullNameAr: 'شريف عماد'),
              DirectoryEntry(id: 'nour', tenantId: 't', fullNameAr: 'نور عادل'),
              DirectoryEntry(id: 'laila', tenantId: 't', fullNameAr: 'ليلى إبراهيم'),
            ]),
      ],
    );

void _noop(String? _) {}

void main() {
  setUpAll(setUpTestEnv);

  for (final (locale, brightness) in variants) {
    testWidgets('live board feed · ${locale.languageCode} · ${brightness.name}', (tester) async {
      await setViewSize(tester, const Size(1400, 1500));
      await tester.pumpWidget(liveApp(FakeLiveSource(), locale: locale, brightness: brightness));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final ar = locale.languageCode == 'ar';
      expect(find.text(ar ? 'في الموعد' : 'On time'), findsWidgets);
      expect(find.text(ar ? 'خارج الدائرة' : 'Out of zone'), findsOneWidget);
      expect(find.text(ar ? 'رفع متأخر' : 'Late upload'), findsWidgets);
      expect(find.text(ar ? 'Mock Location اتكشف · التسجيل اترفض' : 'Mock location detected · rejected'), findsOneWidget);
      expect(find.textContaining(ar ? 'المقر · ٤٢ م · GPS' : 'HQ · 42 m · GPS'), findsWidgets);
      expect(find.text(ar ? 'النقط هي مكان التسجيل لحظة الحضور بس — مفيش تتبع مستمر.' : 'Points are where people checked in — there is no continuous tracking.'), findsOneWidget);
    });
  }

  testWidgets('a Realtime change refreshes the board; leaving disposes the channel', (tester) async {
    await setViewSize(tester, const Size(1400, 1500));
    final source = FakeLiveSource();
    await tester.pumpWidget(liveApp(source));
    await tester.pumpAndSettle();
    expect(source.subscriptions, 1);
    expect(find.text('ليلى إبراهيم'), findsNothing);

    source.events.add(ev('7', 'laila', 10, 31));
    source.trigger!();
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pumpAndSettle();
    expect(find.text('ليلى إبراهيم'), findsOneWidget);
    expect(source.loads, 2);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    expect(source.disposed, 1);
  });

  test('event tone rules', () {
    final l = lookupAppLocalizationsForTest();
    expect(eventTone(l, ev('a', 'x', 9, 0), DayStatus.late).label, 'متأخر');
    expect(eventTone(l, ev('a', 'x', 9, 0, site: null), null).label, 'عن بعد');
  });
}
