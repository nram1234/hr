import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/env/env.dart';
import '../core/l10n/l10n.dart';
import '../core/theme/theme.dart';
import 'preferences.dart';
import 'router.dart';

const localizationsDelegates = <LocalizationsDelegate<Object>>[
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

/// Root widget.
class HrApp extends ConsumerWidget {
  const HrApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: ref.watch(routerProvider),
      debugShowCheckedModeBanner: false,
      locale: ref.watch(localeProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: localizationsDelegates,
      onGenerateTitle: (context) => context.l10n.appName,
      theme: HrTheme.light(),
      darkTheme: HrTheme.dark(),
      themeMode: ref.watch(themeModeProvider),
    );
  }
}

/// Shown instead of the app when the build has no valid env file.
class MissingEnvApp extends StatelessWidget {
  const MissingEnvApp({super.key, required this.problems});

  final List<String> problems;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(child: SelectableText([...problems, '', Env.runHint].join('\n'))),
        ),
      ),
    ),
  );
}
