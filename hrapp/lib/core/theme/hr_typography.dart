import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Type scale (design/tokens.json). Titles & numbers: Readex Pro · Body: IBM Plex Sans Arabic.
abstract final class HrType {
  static TextStyle _s(double size, double lh, FontWeight w) =>
      GoogleFonts.ibmPlexSansArabic(fontSize: size, height: lh / size, fontWeight: w);
  static TextStyle _d(double size, double lh, FontWeight w) =>
      GoogleFonts.readexPro(fontSize: size, height: lh / size, fontWeight: w);

  static TextStyle get displayTime => _d(44, 52, FontWeight.w600);
  static TextStyle get titleXl => _d(32, 44, FontWeight.w600);
  static TextStyle get displayStat => _d(30, 38, FontWeight.w700);
  static TextStyle get titleLarge => _d(26, 38, FontWeight.w600);
  static TextStyle get titleMedium => _d(20, 30, FontWeight.w600);
  static TextStyle get titleSmall => _s(17, 26, FontWeight.w500);
  static TextStyle get body => _s(15, 24, FontWeight.w400);
  static TextStyle get bodyStrong => _s(15, 24, FontWeight.w500);
  static TextStyle get bodySmall => _s(13, 20, FontWeight.w400);
  static TextStyle get label => _s(13, 18, FontWeight.w500);
  static TextStyle get caption => _s(12, 18, FontWeight.w400);
  static TextStyle get overline => _s(11, 16, FontWeight.w500);

  /// Maps the scale onto Material's [TextTheme] so default widgets match.
  static TextTheme textTheme(Color primary, Color secondary) => TextTheme(
        displayLarge: displayTime.copyWith(color: primary),
        headlineLarge: titleXl.copyWith(color: primary),
        headlineMedium: titleLarge.copyWith(color: primary),
        titleLarge: titleMedium.copyWith(color: primary),
        titleMedium: titleSmall.copyWith(color: primary),
        bodyLarge: body.copyWith(color: primary),
        bodyMedium: bodySmall.copyWith(color: primary),
        bodySmall: caption.copyWith(color: secondary),
        labelLarge: bodyStrong.copyWith(color: primary),
        labelMedium: label.copyWith(color: secondary),
        labelSmall: overline.copyWith(color: secondary),
      );
}
