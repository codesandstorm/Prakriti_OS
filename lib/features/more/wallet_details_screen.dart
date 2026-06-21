import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import 'package:mitti_khata/shared/components/buttons/mk_button.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/features/ai_advisor/ai_provider.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'wallet_provider.dart';

class WalletDetailsScreen extends ConsumerStatefulWidget {
  const WalletDetailsScreen({super.key});

  @override
  ConsumerState<WalletDetailsScreen> createState() => _WalletDetailsScreenState();
}

class _GovActivity {
  final String title;
  final String titleHindi;
  final String points;
  final String impact;
  final String verification;
  final bool isSubmitted;

  const _GovActivity({
    required this.title,
    required this.titleHindi,
    required this.points,
    required this.impact,
    required this.verification,
    this.isSubmitted = false,
  });
}

class _WalletDetailsScreenState extends ConsumerState<WalletDetailsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Set<String> _submittedActivities = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final transactions = ref.watch(filteredTransactionsProvider);
    final activeCat = ref.watch(walletCategoryProvider);
    final balance = ref.watch(walletBalanceProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final categories = [
      {'key': null, 'label': 'All (सभी)', 'icon': Icons.wallet_rounded},
      {'key': 'Soil', 'label': 'Soil (मिट्टी)', 'icon': Icons.eco_rounded},
      {'key': 'Tree', 'label': 'Tree (पेड़)', 'icon': Icons.park_rounded},
      {'key': 'Water', 'label': 'Water (जल)', 'icon': Icons.water_drop_rounded},
      {'key': 'Carbon', 'label': 'Carbon (कार्बन)', 'icon': Icons.co2_rounded},
    ];

    final activities = [
      const _GovActivity(
        title: 'Border Tree Plantation',
        titleHindi: 'मेड़ पर वृक्षारोपण',
        points: '+50 Credits',
        impact: '0.5 Tons CO2 Offset per year',
        verification: 'Geotagged & satellite checked',
      ),
      const _GovActivity(
        title: 'Zero Stubble Burning Pledge',
        titleHindi: 'पराली न जलाने का संकल्प',
        points: '+100 Credits',
        impact: 'Clean air index contribution',
        verification: 'Satellite thermal map verified',
      ),
      const _GovActivity(
        title: 'Water Farm Pond Construction',
        titleHindi: 'खेत तालाब निर्माण',
        points: '+150 Credits',
        impact: 'Groundwater table recharge',
        verification: 'Physical survey + coordinates verified',
      ),
      const _GovActivity(
        title: 'Organic Fertilizer Transition',
        titleHindi: 'जैविक खाद उपयोग परिवर्तन',
        points: '+75 Credits',
        impact: 'Soil microbiome restoration',
        verification: 'Receipt scan & Soil health card audit',
      ),
    ];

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
          'Environmental Wallet (ईको-वॉलेट)',
          style: MKTypography.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: MKColors.primary,
          unselectedLabelColor: MKColors.outline,
          indicatorColor: MKColors.primary,
          tabs: const [
            Tab(text: 'Ledger & Analytics (क्रेडिट बही)'),
            Tab(text: 'Eco Activities (पर्यावरण कार्य)'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ── Tab 1: Ledger & Analytics ──
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // Premium Wallet Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg, vertical: MKSpacing.sm),
                  child: MKGradientCard(
                    colors: isDark
                        ? [const Color(0xFF38291F), const Color(0xFF231A14)]
                        : [const Color(0xFFFAF1EC), const Color(0xFFF0DDD2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    padding: const EdgeInsets.all(MKSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Carbon & Eco Balance',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: MKTypography.textTheme.labelMedium?.copyWith(color: MKColors.outline),
                                  ),
                                  Text(
                                    '$balance Credits',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: MKTypography.textTheme.headlineLarge?.copyWith(
                                      color: MKColors.creditGold,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: MKColors.creditGold.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.eco_rounded,
                                color: MKColors.creditGold,
                                size: 32,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: MKSpacing.md),
                        const Divider(height: 1),
                        const SizedBox(height: MKSpacing.md),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _WalletInfoTile(label: 'Estimated Value', value: '₹${(balance * 10).toStringAsFixed(0)}'),
                            const _WalletInfoTile(label: 'Monthly Growth', value: '+15.2%'),
                            const _WalletInfoTile(label: 'CO2 Offset', value: '2.45 Tons'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // AI Explanation CTA
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
                  child: GestureDetector(
                    onTap: () {
                      const prompt = 'Why is my Prakriti Environmental Carbon Credit count at 245 credits? Break down the value of my achievements, and give me a clear list of environmental actions to increase my credits.';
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
                                  'Explain my carbon credits using AI',
                                  style: MKTypography.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold, color: MKColors.primary),
                                ),
                                Text(
                                  'प्रकृति AI द्वारा अपने कार्बन क्रेडिट का विश्लेषण समझें',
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
                ),

                const SizedBox(height: MKSpacing.md),

                // Chart Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Wallet Value Trend (6 Months)',
                        style: MKTypography.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: MKSpacing.sm),
                      Container(
                        height: 140,
                        width: double.infinity,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                          border: Border.all(color: MKColors.outline.withValues(alpha: 0.15)),
                        ),
                        child: CustomPaint(
                          painter: _WalletChartPainter(isDark: isDark),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: MKSpacing.md),

                // Category list header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Transaction History (लेन-देन इतिहास)',
                        style: MKTypography.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

                // Category filter chips
                const SizedBox(height: 8),
                SizedBox(
                  height: 44,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      final isSelected = activeCat == cat['key'];

                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(cat['label'] as String),
                          selected: isSelected,
                          onSelected: (_) {
                            ref.read(walletCategoryProvider.notifier).state = cat['key'] as String?;
                          },
                          selectedColor: MKColors.primaryContainer,
                          labelStyle: TextStyle(
                            color: isSelected ? MKColors.primary : MKColors.onSurface,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            fontSize: 11,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Ledger history list
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(MKSpacing.lg),
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final tx = transactions[index];
                    return Padding(
                      key: Key(tx.id),
                      padding: const EdgeInsets.only(bottom: MKSpacing.sm),
                      child: _ExpandableTransactionCard(tx: tx),
                    );
                  },
                ),
              ],
            ),
          ),

          // ── Tab 2: Environmental Activities ──
          ListView.builder(
            padding: const EdgeInsets.all(MKSpacing.lg),
            itemCount: activities.length,
            itemBuilder: (context, index) {
              final act = activities[index];
              final isSubmitted = _submittedActivities.contains(act.title);

              return Padding(
                padding: const EdgeInsets.only(bottom: MKSpacing.md),
                child: MKCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  act.title,
                                  style: MKTypography.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  act.titleHindi,
                                  style: const TextStyle(color: MKColors.primary, fontSize: 11, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            act.points,
                            style: const TextStyle(color: MKColors.success, fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Impact: ${act.impact}',
                        style: MKTypography.textTheme.bodySmall?.copyWith(color: MKColors.outline),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.verified_user_rounded, size: 12, color: MKColors.primary),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Audit Status: ${act.verification}',
                              style: const TextStyle(fontSize: 10, color: MKColors.primary, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: MKSpacing.md),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                final prompt = 'Explain how "${act.title}" (${act.titleHindi}) benefits the environment and my Prakriti score, and how to verify my actions for the points.';
                                ref.read(aiInitialQueryProvider.notifier).state = prompt;
                                context.go(MKRoutes.aiAdvisor);
                              },
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                side: const BorderSide(color: MKColors.primary),
                              ),
                              child: const Text('AI Details'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: isSubmitted
                                ? const MKSecondaryButton(
                                    label: 'Pending Audit',
                                    fullWidth: true,
                                    onPressed: null,
                                    icon: Icons.hourglass_empty_rounded,
                                  )
                                : MKPrimaryButton(
                                    label: 'Submit Record',
                                    fullWidth: true,
                                    onPressed: () {
                                      setState(() {
                                        _submittedActivities.add(act.title);
                                      });
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Verification queued for ${act.title}!'),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _WalletInfoTile extends StatelessWidget {
  final String label;
  final String value;

  const _WalletInfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: MKColors.primary),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 9, color: MKColors.outline, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _ExpandableTransactionCard extends StatefulWidget {
  final TransactionItem tx;

  const _ExpandableTransactionCard({required this.tx});

  @override
  State<_ExpandableTransactionCard> createState() => _ExpandableTransactionCardState();
}

class _ExpandableTransactionCardState extends State<_ExpandableTransactionCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return MKCard(
      onTap: () {
        setState(() => _isExpanded = !_isExpanded);
      },
      padding: const EdgeInsets.all(MKSpacing.md),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _getCategoryColor(widget.tx.category).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getCategoryIcon(widget.tx.category),
                  color: _getCategoryColor(widget.tx.category),
                  size: 20,
                ),
              ),
              const SizedBox(width: MKSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.tx.title,
                      style: MKTypography.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${widget.tx.date.day}/${widget.tx.date.month}/${widget.tx.date.year} • Ref: ${widget.tx.id}',
                      style: MKTypography.textTheme.bodySmall?.copyWith(color: MKColors.outline),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '+${widget.tx.credits}',
                style: MKTypography.textTheme.titleMedium?.copyWith(
                  color: MKColors.success,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                _isExpanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                color: MKColors.outline,
              )
            ],
          ),
          if (_isExpanded) ...[
            const SizedBox(height: MKSpacing.md),
            const Divider(height: 1),
            const SizedBox(height: MKSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Verification Method', style: MKTypography.textTheme.labelSmall?.copyWith(color: MKColors.outline)),
                    Text(widget.tx.verificationSource, style: MKTypography.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Eco Value Equivalent', style: MKTypography.textTheme.labelSmall?.copyWith(color: MKColors.outline)),
                    Text('₹${(widget.tx.credits * 10).toStringAsFixed(0)} DBT payout', style: const TextStyle(fontWeight: FontWeight.bold, color: MKColors.primary)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ecological Impact: ', style: MKTypography.textTheme.labelSmall?.copyWith(color: MKColors.outline)),
                Expanded(
                  child: Text(
                    widget.tx.impactText,
                    style: MKTypography.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ]
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String cat) {
    switch (cat) {
      case 'Soil': return Icons.eco_rounded;
      case 'Tree': return Icons.park_rounded;
      case 'Water': return Icons.water_drop_rounded;
      default: return Icons.co2_rounded;
    }
  }

  Color _getCategoryColor(String cat) {
    switch (cat) {
      case 'Soil': return MKColors.accent;
      case 'Tree': return Colors.green;
      case 'Water': return Colors.blue;
      default: return Colors.amber[800]!;
    }
  }
}

// Custom Painter for Wallet Chart Trend
class _WalletChartPainter extends CustomPainter {
  final bool isDark;

  _WalletChartPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = Colors.transparent;
    canvas.drawRect(Offset.zero & size, bgPaint);

    final linePaint = Paint()
      ..color = MKColors.creditGold
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()
      ..color = MKColors.primary
      ..style = PaintingStyle.fill;

    final gridPaint = Paint()
      ..color = isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05)
      ..strokeWidth = 1;

    // Draw horizontal grids
    final rows = 4;
    for (int i = 0; i <= rows; i++) {
      final y = size.height * i / rows;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Points (6 months trend)
    // Values: 110, 140, 165, 190, 220, 245
    final values = [110.0, 140.0, 165.0, 190.0, 220.0, 245.0];
    final minVal = 100.0;
    final maxVal = 260.0;

    final path = Path();
    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x = size.width * i / (values.length - 1);
      // Normalized y between 10% and 90% of height
      final pct = (values[i] - minVal) / (maxVal - minVal);
      final y = size.height - (size.height * 0.8 * pct) - (size.height * 0.1);
      final pt = Offset(x, y);
      points.add(pt);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    // Draw background gradient under chart path
    final gradPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final gradPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          MKColors.creditGold.withValues(alpha: 0.25),
          Colors.transparent,
        ],
      ).createShader(Offset.zero & size);

    canvas.drawPath(gradPath, gradPaint);
    canvas.drawPath(path, linePaint);

    // Draw points and values
    for (int i = 0; i < points.length; i++) {
      canvas.drawCircle(points[i], 4, dotPaint);

      // Label
      final tp = TextPainter(
        text: TextSpan(
          text: '${values[i].toInt()}',
          style: TextStyle(
            color: isDark ? Colors.white70 : Colors.black87,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(points[i].dx - (tp.width / 2), points[i].dy - 16));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
