import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';

/// Environmental health status types
enum MKStatus {
  improving,
  stable,
  degrading,
  critical,
  pending,
  verified,
  unknown,
}

/// Mitti Khata Status Chip
/// Small badge indicating environmental/verification status.
class MKStatusChip extends StatelessWidget {
  final MKStatus status;
  final String? customLabel;
  final bool compact;

  const MKStatusChip({
    super.key,
    required this.status,
    this.customLabel,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final config = _statusConfig(status);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? MKSpacing.sm : MKSpacing.md,
        vertical: compact ? 3 : MKSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
        border: Border.all(
          color: config.color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            config.icon,
            size: compact ? 10 : 12,
            color: config.color,
          ),
          const SizedBox(width: 4),
          Text(
            customLabel ?? config.label,
            style: MKTypography.textTheme.labelSmall?.copyWith(
              color: config.color,
              fontWeight: FontWeight.w700,
              fontSize: compact ? 10 : 11,
            ),
          ),
        ],
      ),
    );
  }

  _StatusConfig _statusConfig(MKStatus status) {
    switch (status) {
      case MKStatus.improving:
        return const _StatusConfig(
          label: 'Improving',
          color: MKColors.success,
          backgroundColor: MKColors.successContainer,
          icon: Icons.trending_up_rounded,
        );
      case MKStatus.stable:
        return const _StatusConfig(
          label: 'Stable',
          color: MKColors.warning,
          backgroundColor: MKColors.warningContainer,
          icon: Icons.trending_flat_rounded,
        );
      case MKStatus.degrading:
        return const _StatusConfig(
          label: 'Degrading',
          color: MKColors.error,
          backgroundColor: MKColors.errorContainer,
          icon: Icons.trending_down_rounded,
        );
      case MKStatus.critical:
        return const _StatusConfig(
          label: 'Critical',
          color: MKColors.error,
          backgroundColor: MKColors.errorContainer,
          icon: Icons.warning_amber_rounded,
        );
      case MKStatus.pending:
        return const _StatusConfig(
          label: 'Pending',
          color: MKColors.onSurfaceVariant,
          backgroundColor: MKColors.surfaceVariant,
          icon: Icons.schedule_rounded,
        );
      case MKStatus.verified:
        return const _StatusConfig(
          label: 'Verified',
          color: MKColors.success,
          backgroundColor: MKColors.successContainer,
          icon: Icons.verified_rounded,
        );
      case MKStatus.unknown:
        return const _StatusConfig(
          label: 'Unknown',
          color: MKColors.onSurfaceVariant,
          backgroundColor: MKColors.surfaceVariant,
          icon: Icons.help_outline_rounded,
        );
    }
  }
}

class _StatusConfig {
  final String label;
  final Color color;
  final Color backgroundColor;
  final IconData icon;

  const _StatusConfig({
    required this.label,
    required this.color,
    required this.backgroundColor,
    required this.icon,
  });
}

/// Score Status Label (text only, no background)
class MKScoreStatusText extends StatelessWidget {
  final int score;

  const MKScoreStatusText({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    String label;
    Color color;

    if (score <= 40) {
      label = 'Critical';
      color = MKColors.scoreCritical;
    } else if (score <= 60) {
      label = 'Below Average';
      color = MKColors.scoreWarning;
    } else if (score <= 75) {
      label = 'Average';
      color = MKColors.scoreCaution;
    } else if (score <= 90) {
      label = 'Good';
      color = MKColors.scoreGood;
    } else {
      label = 'Excellent';
      color = MKColors.scoreExcellent;
    }

    return Text(
      label,
      style: MKTypography.textTheme.labelMedium?.copyWith(
        color: color,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
