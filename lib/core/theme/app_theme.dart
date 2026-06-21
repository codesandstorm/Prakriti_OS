import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'color_tokens.dart';
import 'typography_tokens.dart';
import 'spacing_tokens.dart';

/// Mitti Khata App Theme
/// Material Design 3 ThemeData — Light + Dark variants.
/// Government-grade premium aesthetic, earthy & trustworthy.
abstract class MKTheme {
  // ─────────────────────────────────────────────
  // Light Theme
  // ─────────────────────────────────────────────
  static ThemeData get light => _buildTheme(brightness: Brightness.light);

  // ─────────────────────────────────────────────
  // Dark Theme
  // ─────────────────────────────────────────────
  static ThemeData get dark => _buildTheme(brightness: Brightness.dark);

  // ─────────────────────────────────────────────
  // Theme Builder
  // ─────────────────────────────────────────────
  static ThemeData _buildTheme({required Brightness brightness}) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = isDark ? _darkColorScheme : _lightColorScheme;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: MKTypography.textTheme,
      brightness: brightness,
      visualDensity: VisualDensity.standard,

      // ── AppBar ──
      appBarTheme: AppBarTheme(
        backgroundColor: isDark
            ? MKColors.darkSurface
            : MKColors.surface,
        foregroundColor: isDark
            ? MKColors.darkOnSurface
            : MKColors.onSurface,
        elevation: 0,
        scrolledUnderElevation: 2,
        shadowColor: MKColors.shadow.withValues(alpha: 0.08),
        centerTitle: false,
        titleTextStyle: MKTypography.textTheme.titleLarge?.copyWith(
          color: isDark ? MKColors.darkOnSurface : MKColors.onSurface,
          fontWeight: FontWeight.w700,
        ),
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        iconTheme: IconThemeData(
          color: isDark ? MKColors.darkOnSurface : MKColors.onSurface,
          size: MKSpacing.iconMd,
        ),
      ),

      // ── Bottom Navigation ──
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark
            ? MKColors.darkSurface
            : MKColors.surfaceContainerLowest,
        indicatorColor: MKColors.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return MKTypography.textTheme.labelMedium?.copyWith(
              color: MKColors.primary,
              fontWeight: FontWeight.w700,
            );
          }
          return MKTypography.textTheme.labelMedium?.copyWith(
            color: MKColors.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(
              color: MKColors.primary,
              size: 26,
            );
          }
          return const IconThemeData(
            color: MKColors.onSurfaceVariant,
            size: 24,
          );
        }),
        height: MKSpacing.bottomNavHeight,
        elevation: 4,
        shadowColor: MKColors.shadow.withValues(alpha: 0.12),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),

      // ── Navigation Drawer ──
      navigationDrawerTheme: NavigationDrawerThemeData(
        backgroundColor: isDark
            ? MKColors.darkSurface
            : MKColors.surfaceContainerLow,
        elevation: 16,
        indicatorColor: MKColors.primaryContainer,
        labelTextStyle: WidgetStateProperty.all(
          MKTypography.textTheme.labelLarge,
        ),
      ),

      // ── Cards ──
      cardTheme: CardThemeData(
        color: isDark
            ? const Color(0xFF1E2B22)
            : MKColors.surfaceContainerLowest,
        elevation: MKSpacing.elevationSm,
        shadowColor: MKColors.shadow.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        ),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),

      // ── Elevated Button ──
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: MKColors.primary,
          foregroundColor: MKColors.onPrimary,
          disabledBackgroundColor: MKColors.outline.withValues(alpha: 0.12),
          disabledForegroundColor: MKColors.onSurface.withValues(alpha: 0.38),
          minimumSize: const Size.fromHeight(MKSpacing.minTouchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: MKSpacing.xl,
            vertical: MKSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
          ),
          elevation: MKSpacing.elevationMd,
          shadowColor: MKColors.primary.withValues(alpha: 0.3),
          textStyle: MKTypography.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // ── Filled Button ──
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: MKColors.primary,
          foregroundColor: MKColors.onPrimary,
          minimumSize: const Size.fromHeight(MKSpacing.minTouchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: MKSpacing.xl,
            vertical: MKSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
          ),
          textStyle: MKTypography.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // ── Outlined Button ──
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: MKColors.primary,
          minimumSize: const Size.fromHeight(MKSpacing.minTouchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: MKSpacing.xl,
            vertical: MKSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
          ),
          side: const BorderSide(color: MKColors.outline, width: 1.5),
          textStyle: MKTypography.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ── Text Button ──
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: MKColors.primary,
          minimumSize: const Size(MKSpacing.minTouchTarget, MKSpacing.minTouchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: MKSpacing.md,
            vertical: MKSpacing.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
          ),
          textStyle: MKTypography.textTheme.labelLarge,
        ),
      ),

      // ── FAB ──
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: MKColors.secondary,
        foregroundColor: MKColors.onSecondary,
        elevation: MKSpacing.elevationMd,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        ),
        extendedTextStyle: MKTypography.textTheme.labelLarge?.copyWith(
          color: MKColors.onSecondary,
          fontWeight: FontWeight.w700,
        ),
      ),

      // ── Input Decoration ──
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark
            ? const Color(0xFF1E2B22)
            : MKColors.surfaceContainerLow,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: MKSpacing.md,
          vertical: MKSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
          borderSide: const BorderSide(color: MKColors.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
          borderSide: BorderSide(
            color: MKColors.outline.withValues(alpha: 0.5),
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
          borderSide: const BorderSide(color: MKColors.primary, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
          borderSide: const BorderSide(color: MKColors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
          borderSide: const BorderSide(color: MKColors.error, width: 2.0),
        ),
        labelStyle: MKTypography.textTheme.bodyMedium?.copyWith(
          color: MKColors.onSurfaceVariant,
        ),
        hintStyle: MKTypography.textTheme.bodyMedium?.copyWith(
          color: MKColors.onSurfaceVariant.withValues(alpha: 0.6),
        ),
        errorStyle: MKTypography.textTheme.labelSmall?.copyWith(
          color: MKColors.error,
        ),
        prefixIconColor: MKColors.onSurfaceVariant,
        suffixIconColor: MKColors.onSurfaceVariant,
      ),

      // ── Chips ──
      chipTheme: ChipThemeData(
        backgroundColor: isDark
            ? const Color(0xFF1E2B22)
            : MKColors.surfaceContainerHigh,
        selectedColor: MKColors.primaryContainer,
        labelStyle: MKTypography.textTheme.labelMedium,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: MKSpacing.sm,
          vertical: MKSpacing.xs,
        ),
      ),

      // ── Divider ──
      dividerTheme: const DividerThemeData(
        color: MKColors.divider,
        thickness: 1,
        space: 0,
      ),

      // ── List Tile ──
      listTileTheme: ListTileThemeData(
        minLeadingWidth: MKSpacing.iconLg,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: MKSpacing.md,
          vertical: MKSpacing.sm,
        ),
        iconColor: MKColors.onSurfaceVariant,
        textColor: MKColors.onSurface,
        titleTextStyle: MKTypography.textTheme.bodyLarge,
        subtitleTextStyle: MKTypography.textTheme.bodyMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
        ),
      ),

      // ── Bottom Sheet ──
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: MKColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(MKSpacing.radiusXl),
          ),
        ),
        showDragHandle: true,
        dragHandleColor: MKColors.outline,
      ),

      // ── Dialog ──
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? MKColors.darkSurface : MKColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusXl),
        ),
        elevation: MKSpacing.elevationXl,
        titleTextStyle: MKTypography.textTheme.headlineSmall,
        contentTextStyle: MKTypography.textTheme.bodyLarge,
      ),

      // ── Snackbar ──
      snackBarTheme: SnackBarThemeData(
        backgroundColor: MKColors.inverseSurface,
        contentTextStyle: MKTypography.textTheme.bodyMedium?.copyWith(
          color: MKColors.inverseOnSurface,
        ),
        actionTextColor: MKColors.inversePrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        ),
      ),

      // ── Switch ──
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return MKColors.primary;
          }
          return MKColors.outline;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return MKColors.primaryContainer;
          }
          return MKColors.surfaceVariant;
        }),
      ),

      // ── Scrollbar ──
      scrollbarTheme: const ScrollbarThemeData(
        thumbVisibility: WidgetStatePropertyAll(false),
      ),

      // ── Progress Indicator ──
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: MKColors.primary,
        linearTrackColor: MKColors.primaryContainer,
        circularTrackColor: MKColors.primaryContainer,
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Light Color Scheme
  // ─────────────────────────────────────────────
  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: MKColors.primary,
    onPrimary: MKColors.onPrimary,
    primaryContainer: MKColors.primaryContainer,
    onPrimaryContainer: MKColors.onPrimaryContainer,
    secondary: MKColors.secondary,
    onSecondary: MKColors.onSecondary,
    secondaryContainer: MKColors.secondaryContainer,
    onSecondaryContainer: MKColors.onSecondaryContainer,
    tertiary: MKColors.tertiary,
    onTertiary: MKColors.onTertiary,
    tertiaryContainer: MKColors.tertiaryContainer,
    onTertiaryContainer: MKColors.onTertiaryContainer,
    error: MKColors.error,
    onError: MKColors.onError,
    errorContainer: MKColors.errorContainer,
    onErrorContainer: MKColors.onErrorContainer,
    surface: MKColors.surface,
    onSurface: MKColors.onSurface,
    surfaceContainerHighest: MKColors.surfaceContainerHighest,
    onSurfaceVariant: MKColors.onSurfaceVariant,
    outline: MKColors.outline,
    outlineVariant: MKColors.outlineVariant,
    shadow: MKColors.shadow,
    scrim: MKColors.scrim,
    inverseSurface: MKColors.inverseSurface,
    onInverseSurface: MKColors.inverseOnSurface,
    inversePrimary: MKColors.inversePrimary,
  );

  // ─────────────────────────────────────────────
  // Dark Color Scheme
  // ─────────────────────────────────────────────
  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: MKColors.darkPrimary,
    onPrimary: MKColors.darkOnPrimary,
    primaryContainer: Color(0xFF1A4D30),
    onPrimaryContainer: MKColors.primaryContainer,
    secondary: Color(0xFF8BAEC8),
    onSecondary: Color(0xFF0D2B3E),
    secondaryContainer: Color(0xFF1A3A52),
    onSecondaryContainer: MKColors.secondaryContainer,
    tertiary: Color(0xFFCBB8F0),
    onTertiary: Color(0xFF3D246C),
    tertiaryContainer: Color(0xFF543A8C),
    onTertiaryContainer: MKColors.tertiaryContainer,
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: MKColors.darkSurface,
    onSurface: MKColors.darkOnSurface,
    surfaceContainerHighest: Color(0xFF2D3830),
    onSurfaceVariant: Color(0xFFB4C7BA),
    outline: Color(0xFF7A9484),
    outlineVariant: Color(0xFF3D4D42),
    shadow: MKColors.shadow,
    scrim: MKColors.scrim,
    inverseSurface: MKColors.inverseOnSurface,
    onInverseSurface: MKColors.inverseSurface,
    inversePrimary: MKColors.primary,
  );
}
