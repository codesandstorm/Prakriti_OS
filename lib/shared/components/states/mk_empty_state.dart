import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/buttons/mk_button.dart';

/// Mitti Khata Empty State
/// Displayed when a list or section has no data.
/// Uses contextual illustration, message, and optional CTA.
class MKEmptyState extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Color? iconColor;
  final Color? iconBackground;

  const MKEmptyState({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.inbox_rounded,
    this.actionLabel,
    this.onAction,
    this.iconColor,
    this.iconBackground,
  });

  // ── Contextual Factories ──

  factory MKEmptyState.noLands({VoidCallback? onAddLand}) {
    return MKEmptyState(
      icon: Icons.landscape_rounded,
      title: 'No Lands Registered',
      message: 'Register your first land parcel to get your '
          'Prakriti ID and start tracking your environmental health.',
      actionLabel: 'Register Land',
      onAction: onAddLand,
      iconColor: MKColors.secondary,
      iconBackground: MKColors.secondaryContainer,
    );
  }

  factory MKEmptyState.noTimeline() {
    return const MKEmptyState(
      icon: Icons.timeline_rounded,
      title: 'No Events Yet',
      message: 'Your environmental events will appear here '
          'as satellite data, soil tests, and officer visits are recorded.',
      iconColor: MKColors.tertiary,
      iconBackground: MKColors.tertiaryContainer,
    );
  }

  factory MKEmptyState.noRecommendations() {
    return const MKEmptyState(
      icon: Icons.auto_awesome_rounded,
      title: 'No Recommendations Yet',
      message: 'AI recommendations will appear once your land '
          'data has been collected. Register a land to get started.',
      iconColor: MKColors.primary,
      iconBackground: MKColors.primaryContainer,
    );
  }

  factory MKEmptyState.noSchemes() {
    return const MKEmptyState(
      icon: Icons.account_balance_rounded,
      title: 'No Schemes Found',
      message: 'Government schemes eligible for you will appear here '
          'based on your land profile and location.',
      iconColor: MKColors.govNavy,
      iconBackground: MKColors.tertiaryContainer,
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
            // Illustration circle
            Container(
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                color: iconBackground ?? MKColors.surfaceVariant,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 52,
                color: iconColor ?? MKColors.onSurfaceVariant,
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

            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: MKSpacing.xl),
              MKPrimaryButton(
                label: actionLabel!,
                onPressed: onAction,
                fullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
