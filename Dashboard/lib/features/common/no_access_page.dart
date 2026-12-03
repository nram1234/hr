import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/l10n.dart';
import '../../core/widgets/widgets.dart';
import '../auth/data/auth_repository.dart';

/// Shown to employees / team leads who open the dashboard (they use the mobile app).
class NoAccessPage extends ConsumerWidget {
  const NoAccessPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
        body: HrNoAccess(
          action: HrControlButton(
            label: context.l10n.commonSignOut,
            icon: Icons.logout,
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
          ),
        ),
      );
}
