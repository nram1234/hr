import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/theme.dart';
import '../../core/widgets/widgets.dart';

/// Placeholder for screens built in later tasks.
class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({super.key, required this.title, this.showBack = false});

  final String title;
  final bool showBack;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HrSpace.screen, vertical: HrSpace.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showBack)
              HrTopBar(title: title)
            else
              Semantics(header: true, child: Text(title, style: HrType.titleMedium)),
            Expanded(
              child: HrEmpty(icon: Icons.construction_outlined, title: context.l10n.commonComingSoon),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Signed in but no active tenant claims (suspended employee / tenant).
class NoAccessPage extends StatelessWidget {
  const NoAccessPage({super.key, required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HrSpace.screen),
          child: HrEmpty(
            icon: Icons.lock_outline,
            title: l.noAccessTitle,
            body: l.noAccessBody,
            actionLabel: l.authSignOut,
            onAction: onSignOut,
          ),
        ),
      ),
    );
  }
}
