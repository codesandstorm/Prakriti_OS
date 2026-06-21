import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import 'package:mitti_khata/features/ai_advisor/ai_provider.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'pension_provider.dart';

class PensionSimulatorScreen extends ConsumerWidget {
  const PensionSimulatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final simState = ref.watch(pensionSimProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Base pension rate is ₹1,000. Simulated increases are added to it.
    const double basePension = 1000.0;
    final projectedPension = basePension + simState.simulatedPensionIncrease;

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: AppBar(
        backgroundColor: MKColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Prakriti Pension Yojna',
          style: MKTypography.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg, vertical: MKSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pension Projection Hero Display
            MKGradientCard(
              colors: isDark
                  ? [const Color(0xFF1E3A2F), const Color(0xFF142720)]
                  : [const Color(0xFFE8F5E9), const Color(0xFFC8E6C9)],
              padding: const EdgeInsets.all(MKSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Projected Monthly Pension (अनुमानित मासिक पेंशन)',
                    style: MKTypography.textTheme.labelMedium?.copyWith(
                      color: isDark ? Colors.white60 : Colors.green[800],
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${projectedPension.toStringAsFixed(0)} / mo',
                    style: MKTypography.textTheme.headlineLarge?.copyWith(
                      color: isDark ? Colors.greenAccent : Colors.green[900],
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Base: ₹1,000 | Eco Bonus: +₹${simState.simulatedPensionIncrease.toStringAsFixed(0)}',
                    style: MKTypography.textTheme.bodySmall?.copyWith(
                      color: isDark ? Colors.white70 : Colors.green[800],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Divider(color: Colors.white24, height: 1),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatColumn(
                        label: 'Prakriti Score',
                        value: '+${simState.simulatedScoreIncrease.toStringAsFixed(0)} pts',
                        color: Colors.orange[800]!,
                      ),
                      _StatColumn(
                        label: 'Credits Earned',
                        value: '+${simState.simulatedCreditsEarned.toStringAsFixed(0)} cr',
                        color: MKColors.creditGold,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: MKSpacing.md),

            // AI Pension Explainer CTA
            GestureDetector(
              onTap: () {
                final prompt = 'Explain how the Prakriti Pension Scheme works for Ramkishan. Currently, my simulated actions include planting ${simState.treesPlanted} border trees, transitioning ${simState.organicArea.toStringAsFixed(1)} hectares to organic farming, and building ${simState.pondCount} farm ponds. How can I optimize my actions to increase my monthly pension to ₹2,500?';
                ref.read(aiInitialQueryProvider.notifier).state = prompt;
                context.go(MKRoutes.aiAdvisor);
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: MKColors.primary.withValues(alpha: 0.08),
                  border: Border.all(color: MKColors.primary.withValues(alpha: 0.25)),
                  borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.chat_bubble_outline_rounded, color: MKColors.primary, size: 20),
                    const SizedBox(width: MKSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Maximize my pension with Prakriti AI',
                            style: MKTypography.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold, color: MKColors.primary),
                          ),
                          Text(
                            'पेंशन राशि और बढ़ाने के लिए AI की सलाह लें',
                            style: TextStyle(fontSize: 10, color: MKColors.primary.withValues(alpha: 0.75), fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: MKColors.primary),
                  ],
                ),
              ),
            ),

            const SizedBox(height: MKSpacing.lg),

            // Growth Chart Projections
            Text(
              'Retirement Pension Growth Projection',
              style: MKTypography.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: MKSpacing.sm),
            Container(
              height: 150,
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                border: Border.all(color: MKColors.outline.withValues(alpha: 0.15)),
              ),
              child: CustomPaint(
                painter: _PensionChartPainter(
                  isDark: isDark,
                  payout: projectedPension,
                ),
              ),
            ),

            const SizedBox(height: MKSpacing.lg),

            Text(
              'Simulate Environmental Actions (पर्यावरण कार्य जोड़ें)',
              style: MKTypography.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: MKSpacing.xs),
            Text(
              'Move sliders to see how your ecological work raises your future monthly pension.',
              style: MKTypography.textTheme.bodySmall?.copyWith(color: MKColors.outline),
            ),
            const SizedBox(height: MKSpacing.md),

            // Trees planted slider
            _SimulatorControlCard(
              title: 'Plant Border Trees (मेड़ पर वृक्षारोपण)',
              subtitle: 'Current: ${simState.treesPlanted} Trees',
              icon: Icons.park_rounded,
              color: Colors.green,
              value: simState.treesPlanted.toDouble(),
              min: 0,
              max: 100,
              divisions: 20,
              onChanged: (val) {
                ref.read(pensionSimProvider.notifier).updateTrees(val.toInt());
              },
            ),
            const SizedBox(height: MKSpacing.md),

            // Organic farming area slider
            _SimulatorControlCard(
              title: 'Organic Farming Area (जैविक खेती का रकबा)',
              subtitle: 'Current: ${simState.organicArea.toStringAsFixed(1)} Hectares',
              icon: Icons.eco_rounded,
              color: MKColors.accent,
              value: simState.organicArea,
              min: 0.0,
              max: 10.0,
              divisions: 20,
              onChanged: (val) {
                ref.read(pensionSimProvider.notifier).updateOrganicArea(val);
              },
            ),
            const SizedBox(height: MKSpacing.md),

            // Farm ponds slider
            _SimulatorControlCard(
              title: 'Water Harvesting Ponds (तालाब / जल संचयन)',
              subtitle: 'Current: ${simState.pondCount} Ponds',
              icon: Icons.water_drop_rounded,
              color: Colors.blue,
              value: simState.pondCount.toDouble(),
              min: 0,
              max: 5,
              divisions: 5,
              onChanged: (val) {
                ref.read(pensionSimProvider.notifier).updatePonds(val.toInt());
              },
            ),

            const SizedBox(height: MKSpacing.lg),

            // Formula explanation card
            MKCard(
              color: isDark ? const Color(0xFF231C18) : const Color(0xFFFFF8F2),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.2)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, color: Colors.orange, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Calculation Rule (गणना नियम)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MKTypography.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange[900],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const _RuleLine(text: '• Every 1 Border Tree adds ₹10/month to pension.'),
                  const _RuleLine(text: '• Every 1 Hectare organic farming adds ₹80/month to pension.'),
                  const _RuleLine(text: '• Every 1 Water harvesting pond adds ₹150/month to pension.'),
                ],
              ),
            ),
            const SizedBox(height: MKSpacing.xxl),
          ],
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatColumn({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w600,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class _SimulatorControlCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  const _SimulatorControlCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return MKCard(
      padding: const EdgeInsets.all(MKSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: MKSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: MKTypography.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 8),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            activeColor: color,
            inactiveColor: color.withValues(alpha: 0.15),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _RuleLine extends StatelessWidget {
  final String text;

  const _RuleLine({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: MKTypography.textTheme.bodyMedium?.copyWith(
          color: MKColors.onSurface,
          fontSize: 12,
        ),
      ),
    );
  }
}

// Custom Painter for Pension Growth projection bars
class _PensionChartPainter extends CustomPainter {
  final bool isDark;
  final double payout;

  _PensionChartPainter({required this.isDark, required this.payout});

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05)
      ..strokeWidth = 1;

    // Draw horizontal grid lines
    final lines = 3;
    for (int i = 0; i <= lines; i++) {
      final y = size.height * i / lines;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final barPaint = Paint()
      ..style = PaintingStyle.fill;

    // Projected years: 2026, 2029, 2032, 2035, 2038
    final years = ['2026', '2029', '2032', '2035', '2038'];
    final baseIncreaseRates = [1.0, 1.15, 1.35, 1.6, 2.0];

    final widthPerBar = size.width / (years.length * 2 - 1);

    for (int i = 0; i < years.length; i++) {
      final currentRate = baseIncreaseRates[i];
      final currentPayout = payout * currentRate;
      final maxExpectedPayout = 6000.0;

      final barHeight = size.height * 0.8 * (currentPayout / maxExpectedPayout);
      final x = (i * 2) * widthPerBar;
      final y = size.height - barHeight - 16;

      // Color interpolation: greener as it grows
      barPaint.color = Color.lerp(
        MKColors.primary,
        const Color(0xFF2E7D32),
        i / (years.length - 1),
      )!;

      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y, widthPerBar, barHeight),
        const Radius.circular(4),
      );
      canvas.drawRRect(rect, barPaint);

      // Value label
      final tpVal = TextPainter(
        text: TextSpan(
          text: '₹${currentPayout.toInt()}',
          style: TextStyle(
            color: isDark ? Colors.white70 : Colors.black87,
            fontSize: 8,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tpVal.paint(canvas, Offset(x + (widthPerBar / 2) - (tpVal.width / 2), y - 14));

      // Year label
      final tpYear = TextPainter(
        text: TextSpan(
          text: years[i],
          style: TextStyle(
            color: isDark ? Colors.white60 : Colors.black54,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tpYear.paint(canvas, Offset(x + (widthPerBar / 2) - (tpYear.width / 2), size.height - 12));
    }
  }

  @override
  bool shouldRepaint(covariant _PensionChartPainter oldDelegate) {
    return oldDelegate.payout != payout || oldDelegate.isDark != isDark;
  }
}
