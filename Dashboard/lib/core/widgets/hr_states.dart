import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n.dart';
import '../theme/theme.dart';

/// Renders an AsyncValue with the standard loading / error (retry) / data states.
class HrAsync<T> extends StatelessWidget {
  const HrAsync({super.key, required this.value, required this.data, this.onRetry, this.loading});

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;
  final Widget? loading;

  @override
  Widget build(BuildContext context) => switch (value) {
        AsyncData(:final value) => data(value),
        AsyncError(:final error) => HrError(error: error, onRetry: onRetry),
        _ => loading ?? const HrSkeleton(),
      };
}

/// Skeleton blocks shown while loading.
class HrSkeleton extends StatelessWidget {
  const HrSkeleton({super.key, this.lines = 3, this.height = 16});
  final int lines;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Semantics(
      label: context.l10n.commonLoading,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < lines; i++) ...[
            FractionallySizedBox(
              widthFactor: i == lines - 1 ? 0.6 : 1,
              child: Container(
                height: height,
                decoration: BoxDecoration(color: c.bgSunken, borderRadius: BorderRadius.circular(HrRadius.sm)),
              ),
            ),
            if (i < lines - 1) const SizedBox(height: HrSpace.s12),
          ],
        ],
      ),
    );
  }
}

class HrEmpty extends StatelessWidget {
  const HrEmpty({super.key, this.message, this.icon = Icons.inbox_outlined});
  final String? message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Padding(
      padding: const EdgeInsets.all(HrSpace.s24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 32, color: c.textTertiary),
          const SizedBox(height: HrSpace.s8),
          Text(message ?? context.l10n.commonEmpty, style: HrType.bodySmall.copyWith(color: c.textSecondary), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class HrError extends StatelessWidget {
  const HrError({super.key, this.error, this.onRetry});
  final Object? error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.all(HrSpace.s24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: 32, color: c.absent),
          const SizedBox(height: HrSpace.s8),
          Text(l.commonErrorTitle, style: HrType.bodyStrong.copyWith(color: c.textPrimary)),
          Text(l.commonErrorBody, style: HrType.bodySmall.copyWith(color: c.textSecondary), textAlign: TextAlign.center),
          if (onRetry != null) ...[
            const SizedBox(height: HrSpace.s12),
            OutlinedButton(
              style: OutlinedButton.styleFrom(minimumSize: const Size(0, HrSize.webControl)),
              onPressed: onRetry,
              child: Text(l.commonRetry),
            ),
          ],
        ],
      ),
    );
  }
}

class HrNoAccess extends StatelessWidget {
  const HrNoAccess({super.key, this.action});
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock_outline, size: 40, color: c.textTertiary),
            const SizedBox(height: HrSpace.s12),
            Text(l.commonNoAccessTitle, style: HrType.titleMedium.copyWith(color: c.textPrimary), textAlign: TextAlign.center),
            const SizedBox(height: HrSpace.s4),
            Text(l.commonNoAccessBody, style: HrType.body.copyWith(color: c.textSecondary), textAlign: TextAlign.center),
            if (action != null) ...[const SizedBox(height: HrSpace.s16), action!],
          ],
        ),
      ),
    );
  }
}

void showHrSnack(BuildContext context, String message, {bool error = false}) {
  final c = context.hr;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(message, style: HrType.bodySmall.copyWith(color: error ? c.absentText : c.textInverse)),
      backgroundColor: error ? c.absentBg : c.textPrimary,
      behavior: SnackBarBehavior.floating,
      width: 420,
    ));
}
