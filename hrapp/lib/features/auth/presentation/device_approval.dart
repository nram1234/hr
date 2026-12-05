import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import 'session_provider.dart';

/// `true` after a sign-in on a phone that isn't the bound device (bind_device → pending_approval).
/// Cleared on sign-out. Check-in stays blocked server-side (`device_not_bound`) until HR approves.
final deviceApprovalPendingProvider = NotifierProvider<DeviceApprovalPending, bool>(DeviceApprovalPending.new);

class DeviceApprovalPending extends Notifier<bool> {
  @override
  bool build() {
    ref.listen(sessionProvider, (prev, next) {
      if (next == null) state = false;
    });
    return false;
  }

  void set(bool v) => state = v;
}

/// Shown at the top of every tab while the device approval is pending.
class DeviceApprovalBanner extends StatelessWidget {
  const DeviceApprovalBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: HrSpace.s12),
        decoration: BoxDecoration(color: c.delayBg, borderRadius: BorderRadius.circular(HrRadius.webControl)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.phonelink_lock_outlined, size: 20, color: c.delayText),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.deviceApprovalTitle, style: HrType.label.copyWith(color: c.delayText)),
                  const SizedBox(height: 2),
                  Text(l.deviceApprovalBody, style: HrType.caption.copyWith(color: c.delayText, height: 1.6)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
