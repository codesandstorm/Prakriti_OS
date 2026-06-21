import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import 'package:mitti_khata/shared/components/feedback/mk_score_ring.dart';

/// Rebuild LandCard with V2 Hospitality Modernism style
class LandCard extends StatelessWidget {
  final LandHolding land;
  final VoidCallback onTap;

  const LandCard({
    super.key,
    required this.land,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scoreColor = MKColors.scoreColor(land.prakritiScore);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: MKCard(
        onTap: onTap,
        borderRadius: 24, // V2 xl roundedness
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                // Score Ring
                MKScoreRing(
                  score: land.prakritiScore,
                  size: 76,
                  strokeWidth: 8,
                  scoreTextStyle: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: scoreColor,
                  ),
                ),
                const SizedBox(width: 16),

                // Info Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Khasra ${land.surveyNumber}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Hanken Grotesk',
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: MKColors.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: land.isVerified
                                  ? MKColors.tertiary.withValues(alpha: 0.1)
                                  : MKColors.secondary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              land.isVerified ? 'Verified' : 'Pending',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                color: land.isVerified
                                    ? MKColors.tertiary
                                    : MKColors.secondary,
                                fontWeight: FontWeight.bold,
                                fontSize: 9,
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Village: ${land.village} (ग्राम: ${land.village})',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: MKColors.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        'Area: ${land.areaHectares} Hectares • Crop: ${land.primaryCrop}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          color: MKColors.outline,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            
            const SizedBox(height: 16),
            const Divider(height: 1, color: MKColors.borderGray),
            const SizedBox(height: 16),

            // Soil parameters indicators row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _IndicatorItem(
                  icon: Icons.science_rounded,
                  label: 'Carbon',
                  value: '${land.organicCarbon}%',
                  color: MKColors.primary,
                ),
                _IndicatorItem(
                  icon: Icons.water_drop_rounded,
                  label: 'Moisture',
                  value: '${land.waterRetentionIndex}%',
                  color: MKColors.tertiary,
                ),
                _IndicatorItem(
                  icon: Icons.grass_rounded,
                  label: 'pH Level',
                  value: '${land.pHLevel}',
                  color: MKColors.secondary,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _IndicatorItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _IndicatorItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            color: MKColors.outline,
            fontSize: 9,
          ),
        )
      ],
    );
  }
}
