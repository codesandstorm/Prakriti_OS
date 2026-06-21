import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/features/auth/auth_controller.dart';

class GreetingCard extends StatelessWidget {
  final AuthController auth;

  const GreetingCard({super.key, required this.auth});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: MKSpacing.lg,
        vertical: MKSpacing.md,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Namaste Namaskar,',
                style: MKTypography.textTheme.bodyMedium?.copyWith(
                  color: isDark ? MKColors.onSurfaceVariant : MKColors.outline,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: [
                  Text(
                    auth.userName.isNotEmpty ? auth.userName : 'Ramkishan Yadav',
                    style: MKTypography.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.verified_rounded,
                    color: MKColors.secondary,
                    size: 20,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    size: 14,
                    color: MKColors.primary.withValues(alpha: 0.8),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Ashta Village, Sehore (मध्य प्रदेश)',
                    style: MKTypography.textTheme.labelMedium?.copyWith(
                      color: MKColors.primary.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          // Weather widget
          Container(
            padding: const EdgeInsets.all(MKSpacing.sm),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2E2420) : MKColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
              border: Border.all(
                color: isDark ? Colors.transparent : MKColors.primary.withValues(alpha: 0.08),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.wb_sunny_rounded,
                  color: Colors.amber[700],
                  size: 28,
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '31°C',
                      style: MKTypography.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                    Text(
                      'Sunny (धूप)',
                      style: MKTypography.textTheme.labelSmall?.copyWith(
                        color: MKColors.onSurfaceVariant,
                        fontSize: 10,
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
