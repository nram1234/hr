import 'package:flutter/material.dart';

/// Color tokens from `design/tokens.json`, available as a [ThemeExtension]:
/// `Theme.of(context).extension<HrColors>()!` or `context.hr` (see hr_theme.dart).
@immutable
class HrColors extends ThemeExtension<HrColors> {
  const HrColors({
    required this.bgApp,
    required this.bgSurface,
    required this.bgSunken,
    required this.bgOverlay,
    required this.primary,
    required this.primaryPressed,
    required this.tint,
    required this.onPrimary,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textInverse,
    required this.border,
    required this.borderStrong,
    required this.present,
    required this.presentBg,
    required this.presentText,
    required this.delay,
    required this.delayBg,
    required this.delayText,
    required this.absent,
    required this.absentBg,
    required this.absentText,
    required this.leave,
    required this.leaveBg,
    required this.leaveText,
    required this.remote,
    required this.remoteBg,
    required this.remoteText,
    required this.field,
    required this.fieldBg,
    required this.fieldText,
    required this.holiday,
    required this.holidayBg,
    required this.holidayText,
  });

  final Color bgApp, bgSurface, bgSunken, bgOverlay;
  final Color primary, primaryPressed, tint, onPrimary, accent;
  final Color textPrimary, textSecondary, textTertiary, textInverse;
  final Color border, borderStrong;
  final Color present, presentBg, presentText;
  final Color delay, delayBg, delayText;
  final Color absent, absentBg, absentText;
  final Color leave, leaveBg, leaveText;
  final Color remote, remoteBg, remoteText;
  final Color field, fieldBg, fieldText;
  final Color holiday, holidayBg, holidayText;

  static const light = HrColors(
    bgApp: Color(0xFFEEF1F0),
    bgSurface: Color(0xFFFFFFFF),
    bgSunken: Color(0xFFE4E9E8),
    bgOverlay: Color(0xFF0B1414),
    primary: Color(0xFF0F5D5F),
    primaryPressed: Color(0xFF0A4647),
    tint: Color(0xFFDCEDEC),
    onPrimary: Color(0xFFFFFFFF),
    accent: Color(0xFFE7B54A),
    textPrimary: Color(0xFF1C2733),
    textSecondary: Color(0xFF55636B),
    textTertiary: Color(0xFF66747A),
    textInverse: Color(0xFFFFFFFF),
    border: Color(0xFFD9E0DF),
    borderStrong: Color(0xFFB9C4C3),
    present: Color(0xFF2F8F5B),
    presentBg: Color(0xFFDDF1E5),
    presentText: Color(0xFF1F6B42),
    delay: Color(0xFFC98410),
    delayBg: Color(0xFFFBEED2),
    delayText: Color(0xFF8A5A06),
    absent: Color(0xFFC9453F),
    absentBg: Color(0xFFF8DFDD),
    absentText: Color(0xFFA12F2A),
    leave: Color(0xFF3F6FB5),
    leaveBg: Color(0xFFDEE8F5),
    leaveText: Color(0xFF2C5593),
    remote: Color(0xFF7A62B3),
    remoteBg: Color(0xFFE8E2F3),
    remoteText: Color(0xFF5B4690),
    field: Color(0xFFB5562B),
    fieldBg: Color(0xFFF7E3D8),
    fieldText: Color(0xFF8A3D1A),
    holiday: Color(0xFF6B7A80),
    holidayBg: Color(0xFFE6EBEA),
    holidayText: Color(0xFF47555B),
  );

  static const dark = HrColors(
    bgApp: Color(0xFF0E1514),
    bgSurface: Color(0xFF161F1E),
    bgSunken: Color(0xFF1F2A29),
    bgOverlay: Color(0xFF000000),
    primary: Color(0xFF4FB3B0),
    primaryPressed: Color(0xFF3E9895),
    tint: Color(0xFF183433),
    onPrimary: Color(0xFF06201F),
    accent: Color(0xFFE7B54A),
    textPrimary: Color(0xFFE7EEED),
    textSecondary: Color(0xFFA9B7B6),
    textTertiary: Color(0xFF8A9A9E),
    textInverse: Color(0xFF0E1514),
    border: Color(0xFF263332),
    borderStrong: Color(0xFF36494A),
    present: Color(0xFF4CC283),
    presentBg: Color(0xFF15301F),
    presentText: Color(0xFF7DDBA6),
    delay: Color(0xFFE3A33A),
    delayBg: Color(0xFF33280F),
    delayText: Color(0xFFF0C371),
    absent: Color(0xFFEA6C66),
    absentBg: Color(0xFF3A1B1A),
    absentText: Color(0xFFF4A19C),
    leave: Color(0xFF6E9BE0),
    leaveBg: Color(0xFF172540),
    leaveText: Color(0xFFA5C2EE),
    remote: Color(0xFFA58FDB),
    remoteBg: Color(0xFF261F3A),
    remoteText: Color(0xFFC8B8F0),
    field: Color(0xFFE08559),
    fieldBg: Color(0xFF3A2316),
    fieldText: Color(0xFFF2B08F),
    holiday: Color(0xFF93A2A6),
    holidayBg: Color(0xFF242E2E),
    holidayText: Color(0xFFBCC7C9),
  );

  @override
  HrColors copyWith() => this;

  @override
  HrColors lerp(ThemeExtension<HrColors>? other, double t) {
    if (other is! HrColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return HrColors(
      bgApp: l(bgApp, other.bgApp),
      bgSurface: l(bgSurface, other.bgSurface),
      bgSunken: l(bgSunken, other.bgSunken),
      bgOverlay: l(bgOverlay, other.bgOverlay),
      primary: l(primary, other.primary),
      primaryPressed: l(primaryPressed, other.primaryPressed),
      tint: l(tint, other.tint),
      onPrimary: l(onPrimary, other.onPrimary),
      accent: l(accent, other.accent),
      textPrimary: l(textPrimary, other.textPrimary),
      textSecondary: l(textSecondary, other.textSecondary),
      textTertiary: l(textTertiary, other.textTertiary),
      textInverse: l(textInverse, other.textInverse),
      border: l(border, other.border),
      borderStrong: l(borderStrong, other.borderStrong),
      present: l(present, other.present),
      presentBg: l(presentBg, other.presentBg),
      presentText: l(presentText, other.presentText),
      delay: l(delay, other.delay),
      delayBg: l(delayBg, other.delayBg),
      delayText: l(delayText, other.delayText),
      absent: l(absent, other.absent),
      absentBg: l(absentBg, other.absentBg),
      absentText: l(absentText, other.absentText),
      leave: l(leave, other.leave),
      leaveBg: l(leaveBg, other.leaveBg),
      leaveText: l(leaveText, other.leaveText),
      remote: l(remote, other.remote),
      remoteBg: l(remoteBg, other.remoteBg),
      remoteText: l(remoteText, other.remoteText),
      field: l(field, other.field),
      fieldBg: l(fieldBg, other.fieldBg),
      fieldText: l(fieldText, other.fieldText),
      holiday: l(holiday, other.holiday),
      holidayBg: l(holidayBg, other.holidayBg),
      holidayText: l(holidayText, other.holidayText),
    );
  }
}
