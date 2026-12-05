import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/theme/theme.dart';
import 'package:hrapp/core/widgets/widgets.dart';

import '../../helpers.dart';

void main() {
  testWidgets('primary button: coral fill + navy label, tap, loading, disabled', (tester) async {
    var taps = 0;
    await pumpHr(tester, HrButton(label: 'سجّل حضورك', onPressed: () => taps++));
    final style = tester.widget<FilledButton>(find.byType(FilledButton)).style!;
    expect(style.backgroundColor!.resolve({}), HrColors.light.cta);
    expect(style.foregroundColor!.resolve({}), HrColors.light.onCta);
    expect(tester.getSize(find.byType(FilledButton)).height, HrSize.button);
    await tester.tap(find.text('سجّل حضورك'));
    expect(taps, 1);

    await pumpHr(tester, HrButton(label: 'سجّل حضورك', loading: true, onPressed: () => taps++));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    expect(taps, 1);

    await pumpHr(tester, const HrButton(label: 'x', onPressed: null, kind: HrButtonKind.danger));
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);
  });

  testWidgets('segmented: selection + semantics', (tester) async {
    var value = 'mine';
    await pumpHr(
      tester,
      StatefulBuilder(
        builder: (context, setState) => HrSegmented(
          segments: const [('mine', 'طلباتي'), ('team', 'تقويم الفريق'), ('holidays', 'العطلات')],
          selected: value,
          onChanged: (v) => setState(() => value = v),
        ),
      ),
    );
    await tester.tap(find.text('العطلات'));
    await tester.pumpAndSettle();
    expect(value, 'holidays');
    expect(
      tester.getSemantics(find.text('العطلات')),
      isSemantics(isSelected: true, isButton: true, isInMutuallyExclusiveGroup: true, label: 'العطلات'),
    );
  });

  testWidgets('top bar: back arrow is first in reading order (right in Arabic) and pops', (tester) async {
    var backs = 0;
    await pumpHr(tester, HrTopBar(title: 'الإشعارات', onBack: () => backs++, action: const Text('قراءة الكل')));
    final back = tester.getCenter(find.byIcon(Icons.arrow_back));
    final action = tester.getCenter(find.text('قراءة الكل'));
    expect(back.dx, greaterThan(action.dx)); // RTL
    await tester.tap(find.bySemanticsLabel('رجوع'));
    expect(backs, 1);
    tester.semantics.tap(find.semantics.byLabel('رجوع')); // screen-reader activation
    expect(backs, 2);

    await pumpHr(
      tester,
      HrTopBar(title: 'Notifications', onBack: () {}),
      lang: 'en',
    );
    expect(tester.getCenter(find.byIcon(Icons.arrow_back)).dx, lessThan(200)); // LTR
  });

  testWidgets('list row + cards render tokens', (tester) async {
    await pumpHr(
      tester,
      const Column(
        children: [
          HrListRow(title: 'تمت الموافقة على إجازتك', subtitle: '12–14 ديسمبر', icon: Icons.check, highlighted: true),
          SizedBox(height: 8),
          HrCard(child: Text('بطاقة')),
          SizedBox(height: 8),
          HrCard.hero(child: Text('هيرو')),
        ],
      ),
    );
    expect(find.text('12–14 ديسمبر'), findsOneWidget);
    final materials = tester.widgetList<Material>(find.byType(Material)).map((m) => m.color).toList();
    expect(materials, containsAll([HrColors.light.tint, HrColors.light.bgSurface, HrColors.light.sidebar]));
    expect(tester.getSize(find.byType(HrListRow)).height, greaterThanOrEqualTo(HrSize.touchTargetMin));
  });
}
