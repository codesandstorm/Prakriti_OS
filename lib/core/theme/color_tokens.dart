import 'package:flutter/material.dart';

/// Mitti Khata Color Design Tokens — Government Digital Infrastructure V3
/// Deep Forest Green primary palette with nature-inspired accents.
/// Semantic rules:
///   🟢 Green  → Primary / Ecology / Nature
///   🟣 Purple → AI-only accent (Prakriti AI)
///   🔵 Blue   → Water-related elements only
///   Brown is completely removed from primary branding.
abstract class MKColors {
  // ── Surfaces ──
  static const Color surface = Color(0xFFF8F9F6);          // Warm White
  static const Color surfaceDim = Color(0xFFD0DDE8);
  static const Color surfaceBright = Color(0xFFF8F9F6);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFEFF4F0);
  static const Color surfaceContainer = Color(0xFFE6EEE8);
  static const Color surfaceContainerHigh = Color(0xFFDEE9E0);
  static const Color surfaceContainerHighest = Color(0xFFD5E3D8);

  static const Color onSurface = Color(0xFF121C18);
  static const Color onSurfaceVariant = Color(0xFF49564F);
  static const Color inverseSurface = Color(0xFF273130);
  static const Color inverseOnSurface = Color(0xFFE8F1EE);

  // ── Outlines ──
  static const Color outline = Color(0xFF728A7A);
  static const Color outlineVariant = Color(0xFFC8D5CC);

  // ── Primary — Deep Forest Green ──
  static const Color surfaceTint = Color(0xFF1F5E43);
  static const Color primary = Color(0xFF1F5E43);           // Deep Forest Green
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFD4EDDA);  // Light Sage
  static const Color onPrimaryContainer = Color(0xFF0A3D22); // Deep Forest text
  static const Color inversePrimary = Color(0xFFA8D5BA);    // Mint

  // ── Secondary — Slate Blue ──
  static const Color secondary = Color(0xFF3E5C76);          // Slate Blue
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFD6E4F0); // Cool Blue Tint
  static const Color onSecondaryContainer = Color(0xFF1A3A52);

  // ── Tertiary — Soft Lavender (AI Only) ──
  static const Color tertiary = Color(0xFF69519B);           // Soft Lavender
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFA88EDE);
  static const Color onTertiaryContainer = Color(0xFF3D246C);

  // ── Error ──
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  // ── Background ──
  static const Color background = Color(0xFFF4F6F8);        // Soft Grey White
  static const Color onBackground = Color(0xFF121C18);
  static const Color surfaceVariant = Color(0xFFD5E3D8);

  // ── Extended Palette ──
  static const Color sunsetOrange = Color(0xFFFF8A5B);
  static const Color emeraldGreen = Color(0xFF4CAF8D);
  static const Color accent = Color(0xFF6BA368);             // Nature Green accent
  static const Color offWhite = Color(0xFFFAFAFA);
  static const Color borderGray = Color(0xFFE2E8E4);
  static const Color backgroundAlt = Color(0xFFF2F5F3);

  // ── Backward Compatibility Aliases & Helpers ──
  static const Color success = Color(0xFF4CAF8D);
  static const Color successContainer = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFF755A1D);
  static const Color warningContainer = Color(0xFFFED88E);
  static const Color info = Color(0xFF69519B);
  static const Color infoContainer = Color(0xFFA88EDE);
  static const Color transparent = Colors.transparent;
  static const Color divider = Color(0x1F728A7A);
  static const Color shimmerBase = Color(0xFFE6EEE8);
  static const Color shimmerHighlight = Color(0xFFF6F9F7);
  static const Color shadow = Color(0xFF000000);
  static const Color scrim = Color(0xFF000000);

  // ── Domain-Specific Tokens ──
  static const Color creditGold = Color(0xFF755A1D);
  static const Color creditGoldContainer = Color(0xFFFED88E);
  static const Color soilBrown = Color(0xFF6B5B3A);         // Warm Earth (non-primary)
  static const Color waterBlue = Color(0xFF2196F3);          // Blue for water only
  static const Color vegetationGreen = Color(0xFF6BA368);    // Nature Green
  static const Color carbonGrey = Color(0xFF607D6E);

  // ── Government Palette ──
  static const Color govSaffron = Color(0xFFFF9933);         // Indian Tricolor Saffron
  static const Color govGreen = Color(0xFF138808);           // Indian Tricolor Green
  static const Color govNavy = Color(0xFF000080);            // Standard Navy Blue

  // ── Dark Mode Tokens ──
  static const Color darkSurface = Color(0xFF1A2520);
  static const Color darkOnSurface = Color(0xFFE0EDE5);
  static const Color darkPrimary = Color(0xFFA8D5BA);       // Mint for dark mode
  static const Color darkOnPrimary = Color(0xFF003920);

  // ── Score / Status Colors ──
  static const Color scoreCritical = Color(0xFFBA1A1A);
  static const Color scoreWarning = Color(0xFFFF8A5B);
  static const Color scoreCaution = Color(0xFFFED88E);
  static const Color scoreGood = Color(0xFF4CAF8D);
  static const Color scoreExcellent = Color(0xFF4CAF8D);

  static Color scoreColor(int score) {
    if (score <= 40) return scoreCritical;
    if (score <= 60) return scoreWarning;
    if (score <= 75) return scoreCaution;
    if (score <= 90) return scoreGood;
    return scoreExcellent;
  }

  static Color scoreColorFromDouble(double score) => scoreColor(score.round());
}
