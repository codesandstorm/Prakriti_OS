import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/feedback/mk_score_ring.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';

class PrakritiScoreCard extends StatelessWidget {
  final int score;
  final String status;
  final double area;
  final VoidCallback onTap;

  const PrakritiScoreCard({
    super.key,
    required this.score,
    required this.status,
    required this.area,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        child: MKGradientCard(
          colors: isDark
              ? [const Color(0xFF064E3B), const Color(0xFF1C1917)] // Forest Emerald to Warm Black
              : [const Color(0xFFDCFCE7), const Color(0xFFF5F5F4)], // Light Emerald to Warm Stone
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          padding: const EdgeInsets.all(MKSpacing.lg),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Prakriti Score (पर्यावरण स्कोर)',
                      style: MKTypography.textTheme.labelMedium?.copyWith(
                        color: MKColors.outline,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Environmental Passport Status',
                      style: MKTypography.textTheme.bodyMedium?.copyWith(
                        color: MKColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: MKSpacing.sm,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: score >= 75
                                ? MKColors.secondaryContainer
                                : MKColors.primaryContainer,
                            borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
                          ),
                          child: Text(
                            status == 'Improving' ? 'Improving (सुधार जारी)' : 'Stable (स्थिर)',
                            style: MKTypography.textTheme.labelSmall?.copyWith(
                              color: score >= 75
                                  ? MKColors.onSecondaryContainer
                                  : MKColors.onPrimaryContainer,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$area Hectares',
                          style: MKTypography.textTheme.labelMedium?.copyWith(
                            color: MKColors.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Tap to open Environmental Passport & Prakriti ID details.',
                      style: MKTypography.textTheme.bodySmall?.copyWith(
                        color: MKColors.outline,
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(width: MKSpacing.lg),
              
              // Animated Score Ring
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MKScoreRing(
                    score: score,
                    size: 88,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Prakriti Score',
                    style: MKTypography.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 10,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
