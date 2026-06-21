import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'color_tokens.dart';

/// Mitti Khata Typography Design Tokens — Hospitality Modernism
abstract class MKTypography {
  static TextStyle get displayLg => GoogleFonts.hankenGrotesk(
        fontSize: 48,
        fontWeight: FontWeight.w700,
        height: 56 / 48,
        letterSpacing: -0.02,
        color: MKColors.onSurface,
      );

  static TextStyle get displayLgMobile => GoogleFonts.hankenGrotesk(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 44 / 36,
        letterSpacing: -0.02,
        color: MKColors.onSurface,
      );

  static TextStyle get headlineLg => GoogleFonts.hankenGrotesk(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        height: 40 / 32,
        letterSpacing: -0.01,
        color: MKColors.onSurface,
      );

  static TextStyle get headlineMd => GoogleFonts.hankenGrotesk(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 32 / 24,
        color: MKColors.onSurface,
      );

  static TextStyle get bodyLg => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 28 / 18,
        color: MKColors.onSurface,
      );

  static TextStyle get bodyMd => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        color: MKColors.onSurface,
      );

  static TextStyle get bodySm => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 20 / 14,
        color: MKColors.onSurface,
      );

  static TextStyle get labelMd => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        letterSpacing: 0.05,
        color: MKColors.onSurface,
      );

  static TextStyle get labelSm => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 16 / 12,
        color: MKColors.onSurfaceVariant,
      );

  static TextTheme get textTheme => TextTheme(
        displayLarge: displayLg,
        displayMedium: displayLgMobile,
        displaySmall: headlineLg,
        headlineLarge: headlineLg,
        headlineMedium: headlineMd,
        headlineSmall: headlineMd.copyWith(fontSize: 20),
        titleLarge: headlineMd.copyWith(fontSize: 22),
        titleMedium: bodyLg.copyWith(fontWeight: FontWeight.w600),
        titleSmall: bodyMd.copyWith(fontWeight: FontWeight.w600),
        bodyLarge: bodyLg,
        bodyMedium: bodyMd,
        bodySmall: bodySm,
        labelLarge: labelMd,
        labelMedium: labelMd.copyWith(fontSize: 13),
        labelSmall: labelSm,
      );

  // Convenience styles for dashboard
  static TextStyle get scoreHero => displayLgMobile.copyWith(
        fontSize: 64,
        fontWeight: FontWeight.w800,
        color: MKColors.onSurface,
      );

  static TextStyle get greeting => headlineLg.copyWith(
        fontWeight: FontWeight.w700,
      );

  static TextStyle get sectionLabel => labelMd.copyWith(
        color: MKColors.outline,
      );

  static TextStyle get creditAmount => displayLgMobile.copyWith(
        color: MKColors.primary,
      );
}
