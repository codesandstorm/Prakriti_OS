import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';

class QuickActionItem {
  final IconData icon;
  final String label;
  final String labelHindi;
  final Color color;
  final Color onColor;
  final VoidCallback onTap;

  const QuickActionItem({
    required this.icon,
    required this.label,
    required this.labelHindi,
    required this.color,
    required this.onColor,
    required this.onTap,
  });
}

class QuickActionsGrid extends StatelessWidget {
  final List<QuickActionItem> items;

  const QuickActionsGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions (त्वरित कार्य)',
            style: MKTypography.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: MKSpacing.md),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: MKSpacing.md,
              mainAxisSpacing: MKSpacing.md,
              childAspectRatio: 1.45,
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              return InkWell(
                onTap: item.onTap,
                borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                child: Container(
                  padding: const EdgeInsets.all(MKSpacing.md),
                  decoration: BoxDecoration(
                    color: isDark 
                        ? const Color(0xFF2C221D) 
                        : item.color.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                    border: Border.all(
                      color: isDark 
                          ? Colors.white10 
                          : item.color.withValues(alpha: 0.15),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: item.color,
                          borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
                        ),
                        child: Icon(
                          item.icon,
                          color: item.onColor,
                          size: 24,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.label,
                            style: MKTypography.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            item.labelHindi,
                            style: MKTypography.textTheme.bodySmall?.copyWith(
                              color: MKColors.outline,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
