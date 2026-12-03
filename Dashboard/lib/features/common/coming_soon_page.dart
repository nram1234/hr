import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/theme.dart';
import '../../core/widgets/widgets.dart';

/// Placeholder for Phase 2/3 sections (projects, evaluations, billing…).
class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HrPageHeader(title: title),
          const SizedBox(height: HrSpace.s20),
          HrCard(child: HrEmpty(message: context.l10n.reportsPhase2, icon: Icons.schedule)),
        ],
      );
}
