import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/theme/theme.dart';
import 'package:hrapp/core/widgets/widgets.dart';

import '../../helpers.dart';

void main() {
  for (final lang in ['ar', 'en']) {
    for (final dark in [false, true]) {
      final name = '${lang}_${dark ? 'dark' : 'light'}';
      testWidgets('status chips golden $name', (tester) async {
        await pumpHr(
          tester,
          RepaintBoundary(
            key: const Key('chips'),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final s in AttendanceStatus.values) HrStatusChip.attendance(s, lang)],
            ),
          ),
          lang: lang,
          dark: dark,
          size: const Size(390, 200),
        );
        await expectLater(find.byKey(const Key('chips')), matchesGoldenFile('goldens/status_chips_$name.png'));
      });
    }
  }

  testWidgets('chip is one semantic node with the word (never colour alone)', (tester) async {
    await pumpHr(tester, HrStatusChip.attendance(AttendanceStatus.delayed, 'ar'));
    expect(find.text('متأخر'), findsOneWidget);
    expect(find.bySemanticsLabel('متأخر'), findsOneWidget);
  });
}
