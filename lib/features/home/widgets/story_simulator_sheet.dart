import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/features/more/story_simulator_provider.dart';
import 'package:mitti_khata/features/more/wallet_provider.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';

class StorySimulatorSheet extends ConsumerStatefulWidget {
  const StorySimulatorSheet({super.key});

  @override
  ConsumerState<StorySimulatorSheet> createState() => _StorySimulatorSheetState();
}

class _StorySimulatorSheetState extends ConsumerState<StorySimulatorSheet> {
  bool _isAutoPlaying = false;
  Timer? _autoPlayTimer;

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    super.dispose();
  }

  void _toggleAutoPlay() {
    if (_isAutoPlaying) {
      _autoPlayTimer?.cancel();
      setState(() => _isAutoPlaying = false);
    } else {
      setState(() => _isAutoPlaying = true);
      _autoPlayTimer = Timer.periodic(const Duration(milliseconds: 2500), (timer) {
        final currentStep = ref.read(storySimulatorProvider);
        if (currentStep >= 10) {
          timer.cancel();
          setState(() => _isAutoPlaying = false);
        } else {
          ref.read(storySimulatorProvider.notifier).advanceStep();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = ref.watch(storySimulatorProvider);
    final walletBalance = ref.watch(walletBalanceProvider);
    final primaryLand = ref.watch(selectedLandProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final stepDetails = currentStep > 0 && currentStep <= 10
        ? StorySimulatorNotifier.steps[currentStep - 1]
        : null;

    return Container(
      padding: const EdgeInsets.fromLTRB(MKSpacing.lg, MKSpacing.md, MKSpacing.lg, MKSpacing.xl),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1B1614) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(MKSpacing.radiusLg)),
      ),
      child: MainIntersectionLayout(
        currentStep: currentStep,
        stepDetails: stepDetails,
        walletBalance: walletBalance,
        primaryLand: primaryLand,
        isAutoPlaying: _isAutoPlaying,
        isDark: isDark,
        onAdvance: () {
          ref.read(storySimulatorProvider.notifier).advanceStep();
        },
        onReset: () {
          _autoPlayTimer?.cancel();
          setState(() => _isAutoPlaying = false);
          ref.read(storySimulatorProvider.notifier).reset();
        },
        onToggleAutoPlay: _toggleAutoPlay,
      ),
    );
  }
}

class MainIntersectionLayout extends StatelessWidget {
  final int currentStep;
  final SimulationStep? stepDetails;
  final int walletBalance;
  final LandHolding? primaryLand;
  final bool isAutoPlaying;
  final bool isDark;
  final VoidCallback onAdvance;
  final VoidCallback onReset;
  final VoidCallback onToggleAutoPlay;

  const MainIntersectionLayout({
    super.key,
    required this.currentStep,
    required this.stepDetails,
    required this.walletBalance,
    required this.primaryLand,
    required this.isAutoPlaying,
    required this.isDark,
    required this.onAdvance,
    required this.onReset,
    required this.onToggleAutoPlay,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top handle bar
        Center(
          child: Container(
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: isDark ? Colors.white24 : Colors.black12,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: MKSpacing.md),

        // Header Title
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🏆 DPI Pilot Simulation',
                  style: MKTypography.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: MKColors.primary,
                  ),
                ),
                Text(
                  '10-Step Guided Environmental Story',
                  style: MKTypography.textTheme.bodySmall?.copyWith(
                    color: MKColors.outline,
                  ),
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        const Divider(height: MKSpacing.lg),

        if (currentStep == 0) ...[
          // Initial Screen
          Container(
            padding: const EdgeInsets.all(MKSpacing.lg),
            decoration: BoxDecoration(
              color: MKColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
              border: Border.all(color: MKColors.primary.withValues(alpha: 0.15)),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.play_circle_filled_rounded,
                  color: MKColors.primary,
                  size: 64,
                ),
                const SizedBox(height: MKSpacing.md),
                Text(
                  'Explore Mitti Khata in 30 Seconds',
                  style: MKTypography.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: MKSpacing.sm),
                Text(
                  'Simulate a complete environmental economy loop: plantation by a farmer, physical inspection, satellite verification, scoring, and instant financial credit DBT transfer.',
                  style: MKTypography.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ).animate().fadeIn(duration: 400.ms),
        ] else ...[
          // Step progress indicator
          Row(
            children: [
              Text(
                'Step $currentStep of 10',
                style: MKTypography.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: MKColors.primary,
                ),
              ),
              const SizedBox(width: MKSpacing.md),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: currentStep / 10,
                    backgroundColor: isDark ? Colors.white10 : Colors.black12,
                    color: MKColors.primary,
                    minHeight: 8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: MKSpacing.md),

          // Current step card details
          Container(
            key: ValueKey<int>(currentStep),
            padding: const EdgeInsets.all(MKSpacing.md),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF28201C) : const Color(0xFFFAF2ED),
              borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
              border: Border.all(color: MKColors.primary.withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stepDetails?.title ?? '',
                  style: MKTypography.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: MKColors.primary,
                  ),
                ),
                Text(
                  stepDetails?.titleHindi ?? '',
                  style: MKTypography.textTheme.labelSmall?.copyWith(
                    color: MKColors.outline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: MKSpacing.sm),
                Text(
                  stepDetails?.description ?? '',
                  style: MKTypography.textTheme.bodyMedium?.copyWith(height: 1.3),
                ),
                const SizedBox(height: 4),
                Text(
                  stepDetails?.descriptionHindi ?? '',
                  style: MKTypography.textTheme.bodySmall?.copyWith(
                    color: MKColors.outline,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const Divider(height: 24),
                Row(
                  children: [
                    const Icon(Icons.info_outline_rounded, size: 16, color: MKColors.secondary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        stepDetails?.statusText ?? '',
                        style: MKTypography.textTheme.labelSmall?.copyWith(
                          color: MKColors.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ).animate().slideX(begin: 0.1, end: 0, duration: 300.ms).fadeIn(),
        ],

        if (currentStep > 0 && currentStep <= 10) ...[
          const SizedBox(height: MKSpacing.md),
          _FloatingGuideCard(stepNumber: currentStep)
              .animate()
              .fadeIn(duration: 300.ms)
              .slideY(begin: 0.08, end: 0),
        ],

        const SizedBox(height: MKSpacing.lg),

        // Dynamic State Tracker Card
        Container(
          padding: const EdgeInsets.all(MKSpacing.md),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.black.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Live State Sync (लाइव स्टेट)',
                style: MKTypography.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: MKColors.outline,
                ),
              ),
              const SizedBox(height: MKSpacing.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _StateItem(
                    label: 'Prakriti Score',
                    value: '${primaryLand?.prakritiScore ?? 73}',
                    icon: Icons.eco_rounded,
                    color: Colors.green,
                  ),
                  _StateItem(
                    label: 'Tree Canopy',
                    value: '${primaryLand?.treeCoverPercentage ?? 12.5}%',
                    icon: Icons.park_rounded,
                    color: Colors.teal,
                  ),
                  _StateItem(
                    label: 'Wallet Credits',
                    value: '$walletBalance cr',
                    icon: Icons.monetization_on_rounded,
                    color: MKColors.creditGold,
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: MKSpacing.lg),

        // Action Buttons Row
        Row(
          children: [
            if (currentStep > 0) ...[
              OutlinedButton(
                onPressed: onReset,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(60, MKSpacing.minTouchTarget),
                  side: const BorderSide(color: Colors.redAccent),
                  foregroundColor: Colors.redAccent,
                ),
                child: const Text('Reset'),
              ),
              const SizedBox(width: MKSpacing.sm),
            ],
            Expanded(
              child: FilledButton(
                onPressed: currentStep >= 10 ? onReset : onAdvance,
                style: FilledButton.styleFrom(
                  backgroundColor: currentStep >= 10 ? Colors.green : MKColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(MKSpacing.minTouchTarget),
                ),
                child: Text(
                  currentStep == 0
                      ? 'Start Simulator (चालू करें)'
                      : (currentStep >= 10
                          ? 'Story Finished! Reset'
                          : stepDetails?.actionName ?? 'Advance'),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(width: MKSpacing.sm),
            if (currentStep < 10)
              IconButton(
                icon: Icon(
                  isAutoPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded,
                  color: isAutoPlaying ? Colors.amber[800] : MKColors.primary,
                  size: 40,
                ),
                onPressed: onToggleAutoPlay,
                tooltip: isAutoPlaying ? 'Pause Auto Play' : 'Auto Play Story',
              ),
          ],
        ),
      ],
    );
  }
}

class _StateItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StateItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 2),
        Text(
          value,
          style: MKTypography.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 9, color: MKColors.outline),
        ),
      ],
    );
  }
}

class _FloatingGuideCard extends StatelessWidget {
  final int stepNumber;

  const _FloatingGuideCard({required this.stepNumber});

  String _getGuideText() {
    switch (stepNumber) {
      case 1:
        return '💡 Quick Tip: Go to the "Timeline" tab at the bottom to see your new pending event logged!';
      case 2:
        return '💡 Quick Tip: Open "Eco Vault" in the "More" tab to see your digital physical verification report!';
      case 3:
        return '💡 Quick Tip: Check "Timeline". The satellite verification audit has been recorded successfully!';
      case 4:
        return '💡 Quick Tip: Tap "Soil Passport" on the Home dashboard to see your tree cover percentage rise live!';
      case 5:
        return '💡 Quick Tip: Watch the circular Prakriti Score card on your Home screen update instantly to 85!';
      case 6:
        return '💡 Quick Tip: Go to the "More" tab. Your Mitti Credits balance has increased to 745 credits!';
      case 7:
        return '💡 Quick Tip: Tap "Prakriti Pension" in the "More" tab to see your projected monthly payout rise to ₹1,350!';
      case 8:
        return '💡 Quick Tip: Click "Government Schemes" in the "More" tab. The MP Agroforestry subsidy is now unlocked!';
      case 9:
        return '💡 Quick Tip: Scroll to "Ecology Achievements" on the "More" tab to see the "Tree Plantation Star" badge active!';
      case 10:
        return '🎉 Story Complete! You can close this sheet to inspect all changes live on the dashboard.';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF38291F) : const Color(0xFFFAF1EC),
        borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        border: Border.all(color: isDark ? const Color(0xFF7A4528) : const Color(0xFFF0DDD2), width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _getGuideText(),
              style: TextStyle(
                color: isDark ? Colors.amber[100] : const Color(0xFF7A4528),
                fontSize: 12,
                fontWeight: FontWeight.w700,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
