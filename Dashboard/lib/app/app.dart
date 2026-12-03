import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/theme.dart';
import 'preferences.dart';

/// Root widget. The router (D-07) and localizations (D-04) plug in here.
class DashboardApp extends ConsumerWidget {
  const DashboardApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    return MaterialApp(
      title: 'HR SaaS',
      debugShowCheckedModeBanner: false,
      locale: locale,
      theme: HrTheme.light(),
      darkTheme: HrTheme.dark(),
      themeMode: ref.watch(themeModeProvider),
      home: const Scaffold(body: Center(child: Text('HR SaaS'))),
    );
  }
}
