import 'package:flutter/material.dart';
import '../theme/color_tokens.dart';
import '../theme/spacing_tokens.dart';

/// BuildContext extensions for Mitti Khata
extension MKContextExtensions on BuildContext {
  // ─────────────────────────────────────────────
  // Theme
  // ─────────────────────────────────────────────
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  // ─────────────────────────────────────────────
  // Screen Size
  // ─────────────────────────────────────────────
  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  EdgeInsets get padding => MediaQuery.paddingOf(this);
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);
  double get bottomPadding => MediaQuery.paddingOf(this).bottom;
  double get topPadding => MediaQuery.paddingOf(this).top;

  // ─────────────────────────────────────────────
  // Responsive Helpers
  // ─────────────────────────────────────────────
  bool get isPhone => screenWidth < MKSpacing.maxContentWidth;
  bool get isTablet => screenWidth >= MKSpacing.maxContentWidth &&
      screenWidth < MKSpacing.maxTabletWidth;
  bool get isDesktop => screenWidth >= MKSpacing.maxTabletWidth;

  // ─────────────────────────────────────────────
  // Navigation
  // ─────────────────────────────────────────────
  void pop<T>([T? result]) => Navigator.of(this).pop(result);
  bool canPop() => Navigator.of(this).canPop();

  // ─────────────────────────────────────────────
  // Snackbar
  // ─────────────────────────────────────────────
  void showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? MKColors.error : null,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Scaffold
  // ─────────────────────────────────────────────
  ScaffoldState get scaffold => Scaffold.of(this);
  void openDrawer() => Scaffold.of(this).openDrawer();
}
