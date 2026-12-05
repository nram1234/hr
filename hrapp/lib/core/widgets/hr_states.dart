import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../connectivity/connectivity.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'hr_button.dart';

/// Grey placeholder block (`--sk`), radius 12 by default.
class HrSkeleton extends StatelessWidget {
  const HrSkeleton({super.key, this.width, required this.height, this.radius = HrRadius.webControl, this.opacity = 1});

  final double? width;
  final double height;
  final double radius;
  final double opacity;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: opacity,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: context.hr.bgSunken, borderRadius: BorderRadius.circular(radius)),
    ),
  );
}

/// Loading layout from the States board: title + pill, 4 tiles, a big block, 3 fading rows.
/// Announced once as "loading" to screen readers.
class HrSkeletonPage extends StatelessWidget {
  const HrSkeletonPage({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.commonLoading,
    liveRegion: true,
    excludeSemantics: true,
    // Fixed placeholder height: clip it on short screens instead of overflowing.
    child: const SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              HrSkeleton(width: 140, height: 22, radius: HrRadius.sm),
              HrSkeleton(width: 150, height: 36, radius: HrRadius.full),
            ],
          ),
          SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: HrSkeleton(height: 62)),
              SizedBox(width: HrSpace.s8),
              Expanded(child: HrSkeleton(height: 62)),
              SizedBox(width: HrSpace.s8),
              Expanded(child: HrSkeleton(height: 62)),
              SizedBox(width: HrSpace.s8),
              Expanded(child: HrSkeleton(height: 62)),
            ],
          ),
          SizedBox(height: 14),
          HrSkeleton(height: 270),
          SizedBox(height: 14),
          HrSkeleton(height: 60),
          SizedBox(height: 14),
          HrSkeleton(height: 60, opacity: .7),
          SizedBox(height: 14),
          HrSkeleton(height: 60, opacity: .45),
        ],
      ),
    ),
  );
}

/// Empty / first-use state: 120 tint circle with icon, title 17/500, body 14 secondary, optional CTA.
class HrEmpty extends StatelessWidget {
  const HrEmpty({super.key, required this.icon, required this.title, this.body, this.actionLabel, this.onAction});

  final IconData icon;
  final String title;
  final String? body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HrSpace.s16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(color: c.tint, shape: BoxShape.circle),
              child: Icon(icon, size: 52, color: c.primary),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: HrType.titleSmall.copyWith(color: c.textPrimary),
            ),
            if (body != null) ...[
              const SizedBox(height: 14),
              Text(
                body!,
                textAlign: TextAlign.center,
                style: HrType.body.copyWith(fontSize: 14, height: 1.7, color: c.textSecondary),
              ),
            ],
            if (actionLabel != null) ...[
              const SizedBox(height: 20),
              HrButton(label: actionLabel!, onPressed: onAction, expand: false),
            ],
          ],
        ),
      ),
    );
  }
}

/// Full-area error with a retry button (`commonErrorTitle` / `commonErrorBody` by default).
class HrError extends StatelessWidget {
  const HrError({super.key, required this.onRetry, this.title, this.message});

  final VoidCallback onRetry;
  final String? title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HrSpace.s16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(color: c.absentBg, shape: BoxShape.circle),
              child: Icon(Icons.error_outline, size: 30, color: c.absent),
            ),
            const SizedBox(height: HrSpace.s12),
            Semantics(
              liveRegion: true,
              child: Text(
                title ?? l.commonErrorTitle,
                textAlign: TextAlign.center,
                style: HrType.titleSmall.copyWith(color: c.textPrimary),
              ),
            ),
            const SizedBox(height: HrSpace.s8),
            Text(
              message ?? l.commonErrorBody,
              textAlign: TextAlign.center,
              style: HrType.bodySmall.copyWith(height: 1.7, color: c.textSecondary),
            ),
            const SizedBox(height: HrSpace.s16),
            HrButton(label: l.commonRetry, onPressed: onRetry, kind: HrButtonKind.secondary, expand: false),
          ],
        ),
      ),
    );
  }
}

/// "مفيش إنترنت · بنحفظ على الموبايل" status strip (holiday tones, wifi-off icon).
class HrOfflineBanner extends StatelessWidget {
  const HrOfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(color: c.holidayBg, borderRadius: BorderRadius.circular(HrRadius.webControl)),
        child: Row(
          children: [
            Icon(Icons.wifi_off_rounded, size: 20, color: c.holidayText),
            const SizedBox(width: 10),
            Expanded(
              child: Text(context.l10n.commonOffline, style: HrType.bodySmall.copyWith(color: c.holidayText)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows [HrOfflineBanner] above [child] while the device is offline.
class HrOfflineAware extends ConsumerWidget {
  const HrOfflineAware({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offline = ref.watch(isOnlineProvider).value == false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          child: offline
              ? const Padding(
                  padding: EdgeInsets.only(bottom: HrSpace.s12),
                  child: HrOfflineBanner(),
                )
              : const SizedBox.shrink(),
        ),
        Expanded(child: child),
      ],
    );
  }
}

/// Error toast from the States board: dark pill (text-primary bg), info icon, coral "retry".
void showHrErrorToast(BuildContext context, String message, {VoidCallback? onRetry}) {
  final c = context.hr;
  final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: c.textPrimary,
      elevation: 8,
      margin: const EdgeInsetsDirectional.fromSTEB(HrSpace.screen, 0, HrSpace.screen, 34),
      padding: const EdgeInsets.all(14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(HrRadius.webTile)),
      duration: const Duration(seconds: 6),
      content: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 20, color: c.bgApp),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message, style: HrType.bodySmall.copyWith(color: c.bgApp, height: 1.6)),
          ),
          if (onRetry != null) ...[
            const SizedBox(width: 10),
            Semantics(
              button: true,
              child: GestureDetector(
                onTap: () {
                  messenger.hideCurrentSnackBar();
                  onRetry();
                },
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: HrSize.touchTargetMin),
                  child: Text(
                    context.l10n.toastRetry,
                    style: HrType.label.copyWith(color: c.accent, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
