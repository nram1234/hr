import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/env/env.dart';
import '../core/theme/theme.dart';

/// Root widget.
class HrApp extends ConsumerWidget {
  const HrApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: HrTheme.light(),
      darkTheme: HrTheme.dark(),
      home: const Scaffold(body: SizedBox.shrink()),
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
