import 'package:dashboard/core/l10n/l10n.dart';
import 'package:dashboard/core/models/enums.dart';
import 'package:dashboard/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  setUpAll(setUpTestEnv);

  for (final (locale, brightness) in variants) {
    testWidgets('core widgets render · ${locale.languageCode} · ${brightness.name}', (tester) async {
      await setViewSize(tester, const Size(1400, 1000));
      await tester.pumpWidget(testApp(
        Builder(builder: (context) {
          final l = context.l10n;
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HrPageHeader(title: l.overviewTitle, subtitle: 'sub', actions: [HrPrimaryButton(label: l.commonExportExcel, onPressed: () {})]),
                const SizedBox(height: 12),
                SizedBox(width: 200, child: HrKpiTile(label: l.statusPresent, value: Fmt.number(112, context.lang), hint: l.overviewOfEmployees('168'), dot: Colors.green)),
                const SizedBox(height: 12),
                Wrap(spacing: 8, children: [for (final s in DayStatus.values) s.chip(l)]),
                const SizedBox(height: 12),
                const HrEmpty(),
                HrError(onRetry: () {}),
              ],
            ),
          );
        }),
        locale: locale,
        brightness: brightness,
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final ar = locale.languageCode == 'ar';
      expect(find.text(ar ? 'لوحة اليوم' : 'Today'), findsOneWidget);
      expect(find.text(ar ? '١١٢' : '112'), findsOneWidget);
      // status = dot + word: the word is always present
      expect(find.text(ar ? 'متأخر' : 'Late'), findsOneWidget);
      expect(find.text(ar ? 'حاول تاني' : 'Try again'), findsOneWidget);
    });
  }

  testWidgets('KPI tile exposes one semantic label', (tester) async {
    await tester.pumpWidget(testApp(const SizedBox(width: 200, child: HrKpiTile(label: 'حاضر', value: '١١٢', hint: 'من ١٦٨'))));
    expect(find.bySemanticsLabel('حاضر: ١١٢, من ١٦٨'), findsOneWidget);
  });

  test('avatar initials take the first letter of the first two words', () {
    expect(HrAvatar.initials('أحمد سمير'), 'أس');
    expect(HrAvatar.initials('Mona'), 'M');
  });
}
