import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/app/preferences.dart';
import 'package:hrapp/core/l10n/l10n.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Probe extends ConsumerWidget {
  const _Probe();

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
    locale: ref.watch(localeProvider),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Builder(builder: (c) => Text('${Directionality.of(c).name}|${c.l10n.tabHome}|${c.l10n.commonDays(3)}')),
  );
}

Future<ProviderContainer> _pump(WidgetTester tester) async {
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)]);
  addTearDown(container.dispose);
  await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const _Probe()));
  await tester.pumpAndSettle();
  return container;
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ar');
    await initializeDateFormatting('en');
  });

  testWidgets('Arabic is the default (RTL); switching to English flips to LTR and persists', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final container = await _pump(tester);
    expect(find.text('rtl|الرئيسية|3 أيام'), findsOneWidget);

    await container.read(localeProvider.notifier).toggle();
    await tester.pumpAndSettle();
    expect(find.text('ltr|Home|3 days'), findsOneWidget);
    expect((await SharedPreferences.getInstance()).getString(LocaleController.key), 'en');
  });

  testWidgets('saved language is restored on start', (tester) async {
    SharedPreferences.setMockInitialValues({LocaleController.key: 'en'});
    await _pump(tester);
    expect(find.text('ltr|Home|3 days'), findsOneWidget);
  });

  test('digits: Western in the UI (D6), user input normalised', () {
    expect(Fmt.westernDigits('٠٨:٤٢'), '08:42');
    expect(Fmt.westernDigits('۰۱۲۳ abc'), '0123 abc');
    expect(Fmt.arabicIndicDigits('08:42'), '٠٨:٤٢');
    expect(Fmt.number(6120), '6,120');
    expect(Fmt.hm(400), '6:40');
    expect(Fmt.shortDate(DateTime(2026, 12, 3), 'ar'), '3 ديسمبر');
    expect(Fmt.dayDate(DateTime(2026, 12, 3), 'en'), 'Thursday 3 December');
  });
}
