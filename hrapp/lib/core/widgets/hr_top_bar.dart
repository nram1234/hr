import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/theme.dart';

/// Screen header: round back button (44, surface + border), centred title (17/500), optional action.
/// The back arrow follows the text direction (points right in Arabic).
class HrTopBar extends StatelessWidget {
  const HrTopBar({super.key, required this.title, this.onBack, this.action});

  final String title;

  /// Defaults to `Navigator.maybePop`.
  final VoidCallback? onBack;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final pop = onBack ?? () => Navigator.maybePop(context);
    final back = Semantics(
      button: true,
      label: context.l10n.commonBack,
      onTap: pop,
      excludeSemantics: true,
      child: Material(
        color: c.bgSurface,
        shape: CircleBorder(side: BorderSide(color: c.border)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: pop,
          child: SizedBox.square(
            dimension: HrSize.touchTargetMin,
            child: Icon(Icons.arrow_back, size: 22, color: c.textPrimary),
          ),
        ),
      ),
    );
    return SizedBox(
      height: HrSize.touchTargetMin,
      child: Row(
        children: [
          back,
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: HrType.titleSmall.copyWith(color: c.textPrimary),
              ),
            ),
          ),
          // keeps the title centred when there is no action
          action ?? const SizedBox(width: HrSize.touchTargetMin),
        ],
      ),
    );
  }
}
