import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/buttons/mk_button.dart';

/// Mitti Khata Error State
/// Displayed when data fails to load. Includes contextual message and retry.
class MKErrorState extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;
  final IconData icon;

  const MKErrorState({
    super.key,
    this.title = 'Something went wrong',
    this.message = 'We could not load this information. Please try again.',
    this.onRetry,
    this.icon = Icons.wifi_off_rounded,
  });

  // Convenience: network error
  factory MKErrorState.network({VoidCallback? onRetry}) {
    return MKErrorState(
      title: 'No Internet Connection',
      message: 'Please check your internet connection and try again. '
          'Your cached data is still available.',
      icon: Icons.wifi_off_rounded,
      onRetry: onRetry,
    );
  }

  // Convenience: server error
  factory MKErrorState.server({VoidCallback? onRetry}) {
    return MKErrorState(
      title: 'Server Error',
      message: 'Our servers are temporarily unavailable. '
          'Please try again in a few minutes.',
      icon: Icons.cloud_off_rounded,
      onRetry: onRetry,
    );
  }

  // Convenience: permission error
  factory MKErrorState.permission({VoidCallback? onRetry}) {
    return MKErrorState(
      title: 'Permission Denied',
      message: 'You do not have permission to view this information. '
          'Please contact your agriculture officer.',
      icon: Icons.lock_outline_rounded,
      onRetry: onRetry,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(MKSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Error icon in circle
            Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: MKColors.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 48,
                color: MKColors.error,
              ),
            ),

            const SizedBox(height: MKSpacing.xl),

            Text(
              title,
              style: MKTypography.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: MKSpacing.sm),

            Text(
              message,
              style: MKTypography.textTheme.bodyMedium?.copyWith(
                color: MKColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),

            if (onRetry != null) ...[
              const SizedBox(height: MKSpacing.xl),
              MKPrimaryButton(
                label: 'Try Again',
                onPressed: onRetry,
                fullWidth: false,
                icon: Icons.refresh_rounded,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
