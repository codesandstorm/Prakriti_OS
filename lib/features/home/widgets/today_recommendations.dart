import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';

class TodayRecommendations extends StatelessWidget {
  final VoidCallback onTap;

  const TodayRecommendations({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Today's Advice (आज की सलाह)",
                style: MKTypography.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextButton(
                onPressed: onTap,
                child: Text(
                  'Talk to AI',
                  style: MKTypography.textTheme.labelLarge?.copyWith(
                    color: MKColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
          MKCard(
            border: Border.all(
              color: Colors.green.withValues(alpha: isDark ? 0.3 : 0.15),
            ),
            color: isDark 
                ? const Color(0xFF1B261D) 
                : const Color(0xFFF1F8F3),
            padding: const EdgeInsets.all(MKSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.tips_and_updates_rounded,
                    color: Colors.green,
                    size: 24,
                  ),
                ),
                const SizedBox(width: MKSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Boost Nitrogen (नाइट्रोजन बढ़ाएं)',
                        style: MKTypography.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.green[200] : MKColors.secondary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Add organic compost or cover crops like Gram (चना) during this cycle. Your nitrogen levels are slightly lower than optimal in plot 322/1.',
                        style: MKTypography.textTheme.bodyMedium?.copyWith(
                          color: isDark ? Colors.white.withValues(alpha: 0.7) : Colors.black87,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: MKSpacing.md,
                                vertical: 8,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                              ),
                            ),
                            icon: const Icon(Icons.arrow_forward, size: 14),
                            label: const Text(
                              'How? (कैसे?)',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            onPressed: onTap,
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
