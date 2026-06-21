import 'package:flutter/material.dart';

/// Extended Design Tokens for Mitti Khata
/// Supports standard elevations, shadows, transitions, border radii, and icon sizes.
class MKElevations {
  static const double none = 0;
  static const double card = 2;
  static const double button = 1;
  static const double dialog = 6;
  static const double drawer = 8;
  static const double appBar = 4;
}

class MKShadows {
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.06),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.04),
      blurRadius: 4,
      offset: const Offset(0, 1),
    ),
  ];

  static List<BoxShadow> get buttonShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.1),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];
}

class MKDurations {
  static const Duration quick = Duration(milliseconds: 150);
  static const Duration standard = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 600);
}

class MKBorderRadius {
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double full = 999;
}

class MKIconSizes {
  static const double sm = 18;
  static const double md = 24;
  static const double lg = 32;
  static const double xl = 48;
}

class MKBreakpoints {
  static const double mobileMax = 600;
  static const double tabletMax = 900;
}
