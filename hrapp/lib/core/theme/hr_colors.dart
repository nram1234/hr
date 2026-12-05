import 'package:flutter/material.dart';

/// Color tokens (v2.1 navy + coral) from `design/tokens.json`, available as a [ThemeExtension]:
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
    required this.cta,
    required this.onCta,
    required this.sidebar,
    required this.onSidebar,
    required this.sidebarMuted,
    required this.sidebarActive,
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
  /// Primary call-to-action (coral) and its label colour (navy).
  final Color cta, onCta;
  /// Navy sidebar: background, text, muted text, active item background.
  final Color sidebar, onSidebar, sidebarMuted, sidebarActive;

  static const light = HrColors(
    bgApp: Color(0xFFF7F4F0),
    bgSurface: Color(0xFFFFFFFF),
    bgSunken: Color(0xFFEFEBE5),
    bgOverlay: Color(0xFF0B1E25),
    primary: Color(0xFF0F3E4D),
    primaryPressed: Color(0xFF0A2E3A),
    tint: Color(0xFFFFE9E1),
    onPrimary: Color(0xFFFFFFFF),
    accent: Color(0xFFFF9070),
    textPrimary: Color(0xFF0F2A33),
    textSecondary: Color(0xFF4C5F66),
    textTertiary: Color(0xFF5E7078),
    textInverse: Color(0xFFFFFFFF),
    border: Color(0xFFE6E0D8),
    borderStrong: Color(0xFFCFC7BC),
    present: Color(0xFF22B573),
    presentBg: Color(0xFFDDF5E6),
    presentText: Color(0xFF116B43),
    delay: Color(0xFFE0A800),
    delayBg: Color(0xFFFDF3CF),
    delayText: Color(0xFF7A5B00),
    absent: Color(0xFFE5533D),
    absentBg: Color(0xFFFCE3DD),
    absentText: Color(0xFFA3301E),
    leave: Color(0xFF3B7BD8),
    leaveBg: Color(0xFFE1ECFB),
    leaveText: Color(0xFF1F4F96),
    remote: Color(0xFF7A55A0),
    remoteBg: Color(0xFFEEE6F5),
    remoteText: Color(0xFF4B2E66),
    field: Color(0xFF0F8A9A),
    fieldBg: Color(0xFFDAF1F3),
    fieldText: Color(0xFF0A5E69),
    holiday: Color(0xFF7D8C91),
    holidayBg: Color(0xFFE9ECEC),
    holidayText: Color(0xFF4A5A60),
    cta: Color(0xFFFF9070),
    onCta: Color(0xFF0F3E4D),
    sidebar: Color(0xFF0F3E4D),
    onSidebar: Color(0xFFFFFFFF),
    sidebarMuted: Color(0xFFB7CDD3),
    sidebarActive: Color(0xFF1F5466),
  );

  static const dark = HrColors(
    bgApp: Color(0xFF0B1E25),
    bgSurface: Color(0xFF12292F),
    bgSunken: Color(0xFF1A343B),
    bgOverlay: Color(0xFF000000),
    primary: Color(0xFF8FD0DE),
    primaryPressed: Color(0xFFB5E2EC),
    tint: Color(0xFF3A2A27),
    onPrimary: Color(0xFF0B1E25),
    accent: Color(0xFFFF9070),
    textPrimary: Color(0xFFEAF2F3),
    textSecondary: Color(0xFFA8BCC1),
    textTertiary: Color(0xFF879CA2),
    textInverse: Color(0xFF0B1E25),
    border: Color(0xFF24404A),
    borderStrong: Color(0xFF33525C),
    present: Color(0xFF4FD58F),
    presentBg: Color(0xFF123326),
    presentText: Color(0xFF8FE6B6),
    delay: Color(0xFFF6D051),
    delayBg: Color(0xFF33290B),
    delayText: Color(0xFFF8DD7E),
    absent: Color(0xFFFF7A63),
    absentBg: Color(0xFF3B1C17),
    absentText: Color(0xFFFFB1A3),
    leave: Color(0xFF6FA2EC),
    leaveBg: Color(0xFF14263F),
    leaveText: Color(0xFFA9C7F4),
    remote: Color(0xFFB193D6),
    remoteBg: Color(0xFF2A1F38),
    remoteText: Color(0xFFD2BFEA),
    field: Color(0xFF3CC3D3),
    fieldBg: Color(0xFF0E2F34),
    fieldText: Color(0xFF8FDDE6),
    holiday: Color(0xFF9AABB0),
    holidayBg: Color(0xFF22363C),
    holidayText: Color(0xFFC6D2D5),
    cta: Color(0xFFFF9070),
    onCta: Color(0xFF0B1E25),
    sidebar: Color(0xFF0A2A35),
    onSidebar: Color(0xFFFFFFFF),
    sidebarMuted: Color(0xFF9DB7BE),
    sidebarActive: Color(0xFF174B5C),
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
      cta: l(cta, other.cta),
      onCta: l(onCta, other.onCta),
      sidebar: l(sidebar, other.sidebar),
      onSidebar: l(onSidebar, other.onSidebar),
      sidebarMuted: l(sidebarMuted, other.sidebarMuted),
      sidebarActive: l(sidebarActive, other.sidebarActive),
    );
  }
}
