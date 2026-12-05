import 'package:flutter/material.dart';

import 'hr_colors.dart';
import 'hr_spacing.dart';
import 'hr_typography.dart';

/// App themes built from the tokens (v2.1 navy + coral). Use `HrTheme.light()` / `HrTheme.dark()`
/// in MaterialApp, and `context.hr` for token colors inside widgets.
abstract final class HrTheme {
  static ThemeData light() => _build(HrColors.light, Brightness.light);
  static ThemeData dark() => _build(HrColors.dark, Brightness.dark);

  static ThemeData _build(HrColors c, Brightness b) {
    final scheme = ColorScheme(
      brightness: b,
      primary: c.primary,
      onPrimary: c.onPrimary,
      primaryContainer: c.tint,
      onPrimaryContainer: c.primary,
      secondary: c.accent,
      onSecondary: c.onCta,
      error: c.absent,
      onError: c.textInverse,
      errorContainer: c.absentBg,
      onErrorContainer: c.absentText,
      surface: c.bgSurface,
      onSurface: c.textPrimary,
      onSurfaceVariant: c.textSecondary,
      surfaceContainerLowest: c.bgSurface,
      surfaceContainerLow: c.bgApp,
      surfaceContainer: c.bgApp,
      surfaceContainerHigh: c.bgSunken,
      outline: c.borderStrong,
      outlineVariant: c.border,
    );
    final radiusMd = BorderRadius.circular(HrRadius.md);
    return ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.bgApp,
      textTheme: HrType.textTheme(c.textPrimary, c.textSecondary),
      extensions: [c],
      dividerTheme: DividerThemeData(color: c.border, thickness: 1, space: 1),
      cardTheme: CardThemeData(
        color: c.bgSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HrRadius.lg),
          side: BorderSide(color: c.border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        // Primary CTA = coral with navy label (design v2.1).
        style: FilledButton.styleFrom(
          backgroundColor: c.cta,
          foregroundColor: c.onCta,
          minimumSize: const Size.fromHeight(HrSize.button),
          shape: RoundedRectangleBorder(borderRadius: radiusMd),
          textStyle: HrType.bodyStrong,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.textPrimary,
          backgroundColor: c.bgSurface,
          minimumSize: const Size.fromHeight(HrSize.button),
          side: BorderSide(color: c.borderStrong, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: radiusMd),
          textStyle: HrType.bodyStrong,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.bgSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: HrType.body.copyWith(color: c.textTertiary),
        labelStyle: HrType.label.copyWith(color: c.textSecondary),
        border: OutlineInputBorder(borderRadius: radiusMd, borderSide: BorderSide(color: c.border)),
        enabledBorder: OutlineInputBorder(borderRadius: radiusMd, borderSide: BorderSide(color: c.border)),
        focusedBorder: OutlineInputBorder(borderRadius: radiusMd, borderSide: BorderSide(color: c.primary, width: 2)),
        errorBorder: OutlineInputBorder(borderRadius: radiusMd, borderSide: BorderSide(color: c.absent, width: 1.5)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: c.bgSurface,
        indicatorColor: c.tint,
        labelTextStyle: WidgetStatePropertyAll(HrType.caption.copyWith(fontWeight: FontWeight.w500)),
      ),
    );
  }
}

extension HrContext on BuildContext {
  HrColors get hr => Theme.of(this).extension<HrColors>()!;
}
