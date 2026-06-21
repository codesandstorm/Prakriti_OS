/// Mitti Khata Spacing Design Tokens
/// All spacing, radius, and touch target constants.
/// Designed for semi-literate farmers: large targets, premium spacing.
abstract class MKSpacing {
  // ─────────────────────────────────────────────
  // Base Spacing Scale (4px grid)
  // ─────────────────────────────────────────────
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
  static const double xxxl = 64.0;
  static const double huge = 80.0;

  // ─────────────────────────────────────────────
  // Touch Targets (Accessibility)
  // Minimum 56dp for farmers with large fingers
  // ─────────────────────────────────────────────
  static const double minTouchTarget = 56.0;
  static const double iconButtonSize = 56.0;
  static const double fabSize = 72.0;
  static const double bottomNavHeight = 80.0;
  static const double appBarHeight = 64.0;

  // ─────────────────────────────────────────────
  // Corner Radii (Material 3)
  // ─────────────────────────────────────────────
  static const double radiusNone = 0.0;
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 16.0;
  static const double radiusLg = 24.0;
  static const double radiusXl = 28.0;
  static const double radiusXxl = 32.0;
  static const double radiusFull = 100.0;

  // ─────────────────────────────────────────────
  // Screen Padding
  // ─────────────────────────────────────────────
  static const double screenPaddingH = 20.0;
  static const double screenPaddingV = 16.0;
  static const double cardPadding = 20.0;
  static const double listItemPaddingH = 20.0;
  static const double listItemPaddingV = 16.0;

  // ─────────────────────────────────────────────
  // Elevation
  // ─────────────────────────────────────────────
  static const double elevationNone = 0.0;
  static const double elevationSm = 1.0;
  static const double elevationMd = 3.0;
  static const double elevationLg = 6.0;
  static const double elevationXl = 8.0;

  // ─────────────────────────────────────────────
  // Icon Sizes
  // ─────────────────────────────────────────────
  static const double iconSm = 20.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;
  static const double iconXl = 48.0;
  static const double iconXxl = 64.0;

  // ─────────────────────────────────────────────
  // Score Ring
  // ─────────────────────────────────────────────
  static const double scoreRingSmall = 80.0;
  static const double scoreRingMedium = 120.0;
  static const double scoreRingLarge = 160.0;
  static const double scoreRingHero = 200.0;

  // ─────────────────────────────────────────────
  // Avatar Sizes
  // ─────────────────────────────────────────────
  static const double avatarSm = 36.0;
  static const double avatarMd = 48.0;
  static const double avatarLg = 64.0;
  static const double avatarXl = 96.0;

  // ─────────────────────────────────────────────
  // Max Content Width (responsive)
  // ─────────────────────────────────────────────
  static const double maxContentWidth = 480.0;
  static const double maxTabletWidth = 768.0;
}
