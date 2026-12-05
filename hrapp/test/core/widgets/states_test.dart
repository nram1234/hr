import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/connectivity/connectivity.dart';
import 'package:hrapp/core/widgets/widgets.dart';

import '../../helpers.dart';

void main() {
  testWidgets('skeleton page is announced as loading', (tester) async {
    await pumpHr(tester, const SingleChildScrollView(child: HrSkeletonPage()));
    expect(find.bySemanticsLabel('جاري التحميل…'), findsOneWidget);
    expect(find.byType(HrSkeleton), findsNWidgets(10));
  });

  testWidgets('empty state matches the States board copy + CTA', (tester) async {
    var taps = 0;
    await pumpHr(
      tester,
      HrEmpty(
        icon: Icons.event_note_outlined,
        title: 'لسه مطلبتش أي إجازة',
        body: 'رصيدك 21 يوم سنوي و6 أيام عارضة. لما تطلب إجازة هتلاقي حالتها هنا خطوة بخطوة.',
        actionLabel: 'اطلب أول إجازة',
        onAction: () => taps++,
      ),
    );
    expect(find.text('لسه مطلبتش أي إجازة'), findsOneWidget);
    await tester.tap(find.text('اطلب أول إجازة'));
    expect(taps, 1);
  });

  testWidgets('error state: default copy (ar/en) + retry', (tester) async {
    var retries = 0;
    await pumpHr(tester, HrError(onRetry: () => retries++));
    expect(find.text('حصلت مشكلة'), findsOneWidget);
    await tester.tap(find.text('حاول تاني'));
    expect(retries, 1);
    await pumpHr(tester, HrError(onRetry: () {}), lang: 'en');
    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('offline banner copy', (tester) async {
    await pumpHr(tester, const HrOfflineBanner());
    expect(find.text('مفيش إنترنت · بنحفظ على الموبايل'), findsOneWidget);
    await pumpHr(tester, const HrOfflineBanner(), lang: 'en');
    expect(find.text('No internet · saving on your phone'), findsOneWidget);
  });

  testWidgets('offline-aware shell shows the banner only while offline', (tester) async {
    final online = StreamController<bool>();
    addTearDown(online.close);
    await pumpHr(
      tester,
      ProviderScope(
        overrides: [isOnlineProvider.overrideWith((ref) => online.stream)],
        child: const HrOfflineAware(child: Text('content')),
      ),
    );
    online.add(true);
    await tester.pumpAndSettle();
    expect(find.byType(HrOfflineBanner), findsNothing);
    online.add(false);
    await tester.pumpAndSettle();
    expect(find.byType(HrOfflineBanner), findsOneWidget);
    expect(find.text('content'), findsOneWidget);
  });

  testWidgets('error toast: board copy + retry', (tester) async {
    var retries = 0;
    await pumpHr(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () => showHrErrorToast(
            context,
            'معرفناش نحمّل سجل الحضور. اتأكد من النت وجرّب تاني.',
            onRetry: () => retries++,
          ),
          child: const Text('go'),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.text('معرفناش نحمّل سجل الحضور. اتأكد من النت وجرّب تاني.'), findsOneWidget);
    await tester.tap(find.text('إعادة المحاولة'));
    await tester.pumpAndSettle();
    expect(retries, 1);
    expect(find.text('إعادة المحاولة'), findsNothing);
  });
}
