import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/app/app.dart';
import 'package:hrapp/app/preferences.dart';
import 'package:hrapp/core/theme/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

Future<ProviderContainer> _pump(WidgetTester tester, Map<String, Object> saved) async {
  SharedPreferences.setMockInitialValues(saved);
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs), sessionOverride(null)],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const HrApp()));
  return container;
}

MaterialApp _app(WidgetTester tester) => tester.widget<MaterialApp>(find.byType(MaterialApp));

void main() {
  testWidgets('app uses HrTheme light/dark and follows the system by default', (tester) async {
    await _pump(tester, {});
    final app = _app(tester);
    expect(app.themeMode, ThemeMode.system);
    expect(app.theme!.extension<HrColors>(), HrColors.light);
    expect(app.darkTheme!.extension<HrColors>(), HrColors.dark);
  });

  testWidgets('theme mode switches and is persisted', (tester) async {
    final container = await _pump(tester, {ThemeModeController.key: 'light'});
    expect(_app(tester).themeMode, ThemeMode.light);
    await container.read(themeModeProvider.notifier).set(ThemeMode.dark);
    await tester.pump();
    expect(_app(tester).themeMode, ThemeMode.dark);
    expect((await SharedPreferences.getInstance()).getString(ThemeModeController.key), 'dark');
  });
}
