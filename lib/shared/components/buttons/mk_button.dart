import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';

/// Mitti Khata Button Variants — Hospitality Modernism Design System V2
/// Minimum 56dp touch targets for accessibility.

class MKPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;
  final IconData? icon;
  final double? height;

  const MKPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: fullWidth ? double.infinity : null,
      height: height ?? MKSpacing.minTouchTarget,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [MKColors.primary, MKColors.sunsetOrange],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(8), // DEFAULT: 0.5rem (8px)
        boxShadow: [
          BoxShadow(
            color: MKColors.onSurface.withValues(alpha: 0.15),
            offset: const Offset(0, 4),
            blurRadius: 20,
            spreadRadius: -4,
          )
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          minimumSize: Size(
            fullWidth ? double.infinity : 0,
            height ?? MKSpacing.minTouchTarget,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: MKSpacing.iconMd, color: Colors.white),
                    const SizedBox(width: MKSpacing.sm),
                  ],
                  Text(
                    label,
                    style: MKTypography.labelMd.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class MKSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;
  final IconData? icon;

  const MKSecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: Size(
          fullWidth ? double.infinity : 0,
          MKSpacing.minTouchTarget,
        ),
        backgroundColor: MKColors.secondaryContainer.withValues(alpha: 0.1),
        foregroundColor: MKColors.secondary,
        side: const BorderSide(
          color: MKColors.secondary,
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // DEFAULT: 8px
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24),
      ),
      child: isLoading
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: MKColors.secondary,
              ),
            )
          : Row(
              mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: MKSpacing.iconMd),
                  const SizedBox(width: MKSpacing.sm),
                ],
                Text(
                  label,
                  style: MKTypography.labelMd.copyWith(
                    color: MKColors.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
    );
  }
}

class MKOutlineButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;
  final IconData? icon;
  final Color? foregroundColor;
  final Color? borderColor;

  const MKOutlineButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
    this.foregroundColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: Size(
          fullWidth ? double.infinity : 0,
          MKSpacing.minTouchTarget,
        ),
        foregroundColor: foregroundColor ?? MKColors.primary,
        side: BorderSide(
          color: borderColor ?? MKColors.outline,
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: isLoading
          ? SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: foregroundColor ?? MKColors.primary,
              ),
            )
          : Row(
              mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: MKSpacing.iconMd),
                  const SizedBox(width: MKSpacing.sm),
                ],
                Text(
                  label,
                  style: MKTypography.labelMd.copyWith(
                    color: foregroundColor ?? MKColors.primary,
                  ),
                ),
              ],
            ),
    );
  }
}

class MKTextButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? foregroundColor;

  const MKTextButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: foregroundColor ?? MKColors.primary,
        minimumSize: const Size(
          MKSpacing.minTouchTarget,
          MKSpacing.minTouchTarget,
        ),
        textStyle: MKTypography.labelMd,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: MKSpacing.iconMd),
            const SizedBox(width: MKSpacing.xs),
          ],
          Text(label),
        ],
      ),
    );
  }
}

class MKIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final Color? color;
  final Color? backgroundColor;

  const MKIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.tooltip,
    this.color,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip ?? '',
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          width: MKSpacing.iconButtonSize,
          height: MKSpacing.iconButtonSize,
          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: MKSpacing.iconMd,
            color: color ?? MKColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
