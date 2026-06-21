import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';

/// Mitti Khata Card Widget — Hospitality Modernism Design System V2
/// Default 24px roundedness, Level 1 soft ambient shadow, and 1px border.

class MKCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? color;
  final double? borderRadius;
  final BoxBorder? border;
  final Gradient? gradient;

  const MKCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.color,
    this.borderRadius,
    this.border,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final defaultRadius = borderRadius ?? 24.0; // V2 XL = 24.0

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(defaultRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(defaultRadius),
        child: Ink(
          decoration: BoxDecoration(
            color: gradient == null ? (color ?? MKColors.surfaceContainerLowest) : null,
            gradient: gradient,
            borderRadius: BorderRadius.circular(defaultRadius),
            border: border ?? Border.all(color: MKColors.borderGray, width: 1.0),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1F2937).withValues(alpha: 0.12),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: padding ?? const EdgeInsets.all(MKSpacing.cardPadding),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Gradient card — used for hero sections, score displays
class MKGradientCard extends StatelessWidget {
  final Widget child;
  final List<Color> colors;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final double? borderRadius;
  final AlignmentGeometry begin;
  final AlignmentGeometry end;

  const MKGradientCard({
    super.key,
    required this.child,
    required this.colors,
    this.padding,
    this.onTap,
    this.borderRadius,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
  });

  @override
  Widget build(BuildContext context) {
    return MKCard(
      padding: padding,
      onTap: onTap,
      borderRadius: borderRadius,
      gradient: LinearGradient(
        begin: begin,
        end: end,
        colors: colors,
      ),
      child: child,
    );
  }
}

/// Section Card — with header title, optional action, and 1px separator
class MKSectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? action;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;

  const MKSectionCard({
    super.key,
    required this.title,
    required this.child,
    this.action,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return MKCard(
      padding: EdgeInsets.zero,
      borderRadius: borderRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: MKSpacing.cardPadding,
              vertical: 16,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Hanken Grotesk',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: MKColors.onSurface,
                    ),
                  ),
                ),
                if (action != null) action!,
              ],
            ),
          ),
          // 1px horizontal rule separating header
          const Divider(height: 1, color: MKColors.borderGray),
          Padding(
            padding: padding ?? const EdgeInsets.all(MKSpacing.cardPadding),
            child: child,
          ),
        ],
      ),
    );
  }
}
