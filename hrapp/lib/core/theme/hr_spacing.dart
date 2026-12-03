/// Spacing, radius and size tokens (design/tokens.json).
abstract final class HrSpace {
  static const double s4 = 4, s8 = 8, s12 = 12, s16 = 16, s20 = 20, s24 = 24, s28 = 28, s32 = 32;
  /// Mobile screen side padding.
  static const double screen = 20;
}

abstract final class HrRadius {
  static const double sm = 8, md = 14, lg = 22, full = 999;
  /// Web dashboard: controls (inputs/filter buttons), KPI tiles, cards.
  static const double webControl = 12, webTile = 16, webCard = 20;
}

abstract final class HrSize {
  static const double touchTargetMin = 44;
  static const double button = 52;
  static const double input = 52;
  static const double chip = 28;
  static const double tabBar = 84;
  static const double webSidebar = 264;
  static const double webControl = 42;
  static const double webContentMax = 1440;
}
