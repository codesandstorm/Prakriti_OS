import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart' as legacy_provider;
import 'package:go_router/go_router.dart';

import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/features/auth/auth_controller.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'package:mitti_khata/features/ai_advisor/ai_provider.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import 'package:mitti_khata/shared/components/feedback/mk_score_ring.dart';
import 'package:mitti_khata/shared/components/navigation/global_search_sheet.dart';
import 'package:mitti_khata/core/services/connectivity_service.dart';
import 'package:mitti_khata/features/more/schemes_provider.dart';
import 'package:mitti_khata/features/more/wallet_provider.dart';
import 'package:mitti_khata/features/more/pension_provider.dart';

/// Farmer Home Dashboard Screen — Redesigned according to Phase 2 Specs
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  // Tasks list state (simulating completion)
  final Set<String> _completedTasks = {};

  @override
  Widget build(BuildContext context) {
    final auth = legacy_provider.Provider.of<AuthController>(context);
    final land = ref.watch(selectedLandProvider);

    final score = land?.prakritiScore ?? 73;
    final status = land?.environmentalStatus ?? 'Stable';
    final area = land?.areaHectares ?? 1.5;
    final khasra = land?.surveyNumber ?? '322/1';
    final village = land?.village ?? 'Sehore Block';

    return Scaffold(
      backgroundColor: MKColors.background,
      appBar: AppBar(
        backgroundColor: MKColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded, color: MKColors.onSurface),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        title: Row(
          children: [
            const Text(
              'Mitti Khata',
              style: TextStyle(
                fontFamily: 'Hanken Grotesk',
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: MKColors.onSurface,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: MKColors.onSurface),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => const GlobalSearchSheet(),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: MKColors.onSurface),
            onPressed: () => context.go(MKRoutes.notifications),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        color: MKColors.primary,
        backgroundColor: Colors.white,
        onRefresh: () async {
          await Future.delayed(const Duration(milliseconds: 300));
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildConnectivityBanner(),
              if (ref.watch(connectivityProvider) != MKConnectivityState.connected)
                const SizedBox(height: 12),
              // 1. Greeting Header
              _buildGreetingHeader(auth, village),
              const SizedBox(height: 16),

              // Benefits Quick Bar
              _buildBenefitsQuickBar(context),
              const SizedBox(height: 24),

              // 2. Today's AI Summary Card
              _buildTodayAiSummary()
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: 0.05, end: 0),
              const SizedBox(height: 24),

              // 3. Prakriti Score Card
              _buildPrakritiScoreCard(score, status)
                  .animate()
                  .fadeIn(delay: 100.ms, duration: 400.ms),
              const SizedBox(height: 24),

              // 4. My Land Overview
              _buildMyLandSection(land, area, khasra)
                  .animate()
                  .fadeIn(delay: 150.ms, duration: 400.ms),
              const SizedBox(height: 24),

              // 5. Today's Tasks
              _buildTodayTasksSection()
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 400.ms),
              const SizedBox(height: 24),

              // 6. Government Schemes
              _buildGovernmentSchemesSection()
                  .animate()
                  .fadeIn(delay: 250.ms, duration: 400.ms),
              const SizedBox(height: 24),

              // 7. Recent Notifications Timeline
              _buildNotificationsSection()
                  .animate()
                  .fadeIn(delay: 300.ms, duration: 400.ms),
              const SizedBox(height: 24),

              // 8. Quick Actions Grid
              _buildQuickActionsGrid(context)
                  .animate()
                  .fadeIn(delay: 350.ms, duration: 400.ms),
              const SizedBox(height: 96), // Space for floating bottom navigation dock
            ],
          ),
        ),
      ),
    );
  }

  // ── 1. GREETING HEADER ──
  Widget _buildGreetingHeader(AuthController auth, String village) {
    final name = auth.userName.isNotEmpty ? auth.userName : 'Ramkishan Yadav';

    return Row(
      children: [
        // Profile Picture Avatar
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: MKColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
            border: Border.all(color: MKColors.primary, width: 1.5),
          ),
          child: const Center(
            child: Icon(Icons.person_rounded, color: MKColors.primary, size: 28),
          ),
        ),
        const SizedBox(width: 12),
        // Greeting & Village Name
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Namaste, $name 👋',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Hanken Grotesk',
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: MKColors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Village: $village • Sehore District',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: MKColors.outline,
                ),
              ),
            ],
          ),
        ),
        // Compact Weather Badge
        GestureDetector(
          onTap: () {
            ref.read(aiInitialQueryProvider.notifier).state = "Explain weather impact for Rain 31°C and crop actions";
            context.go(MKRoutes.aiAdvisor);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: MKColors.backgroundAlt,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: MKColors.borderGray, width: 1),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.wb_cloudy_rounded, color: Colors.blueAccent, size: 14),
                SizedBox(width: 4),
                Text(
                  '31°C • Rain ☔',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: MKColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── BENEFITS QUICK SUMMARY BAR ──
  Widget _buildBenefitsQuickBar(BuildContext context) {
    final balance = ref.watch(walletBalanceProvider);
    final pensionState = ref.watch(pensionSimProvider);
    final schemes = ref.watch(govSchemesProvider);

    final projectedPension = 1000.0 + pensionState.simulatedPensionIncrease;
    final eligibleCount = schemes.where((s) => !s.isApplied).length;

    return Row(
      children: [
        // Carbon Credits Summary Capsule
        Expanded(
          child: GestureDetector(
            onTap: () => context.push(MKRoutes.walletDetails),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              decoration: BoxDecoration(
                color: MKColors.creditGold.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: MKColors.creditGold.withValues(alpha: 0.2), width: 1.2),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.monetization_on_rounded, color: MKColors.creditGold, size: 16),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$balance Cr',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: MKColors.onSurface),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Text(
                          'Carbon Wallet',
                          style: TextStyle(fontSize: 8, fontWeight: FontWeight.w700, color: MKColors.outline),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Pension Projection Summary Capsule
        Expanded(
          child: GestureDetector(
            onTap: () => context.push(MKRoutes.pensionSimulator),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.withValues(alpha: 0.2), width: 1.2),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.savings_rounded, color: Colors.blue, size: 16),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '₹${projectedPension.toStringAsFixed(0)}',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: MKColors.onSurface),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Text(
                          'Prakriti Pension',
                          style: TextStyle(fontSize: 8, fontWeight: FontWeight.w700, color: MKColors.outline),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Government Schemes Summary Capsule
        Expanded(
          child: GestureDetector(
            onTap: () => context.push(MKRoutes.govSchemes),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              decoration: BoxDecoration(
                color: MKColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: MKColors.primary.withValues(alpha: 0.2), width: 1.2),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.account_balance_rounded, color: MKColors.primary, size: 16),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$eligibleCount Eligible',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: MKColors.onSurface),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Text(
                          'Gov Schemes',
                          style: TextStyle(fontSize: 8, fontWeight: FontWeight.w700, color: MKColors.outline),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── 2. TODAY'S AI SUMMARY ──
  Widget _buildTodayAiSummary() {
    return MKCard(
      padding: EdgeInsets.zero,
      borderRadius: 16,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF142E1E), Color(0xFF0E2116)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome_rounded, color: Colors.amberAccent, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'TODAY\'S AI SUMMARY',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Your organic carbon index is stable at 0.68%. Rain expected tomorrow afternoon.',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                color: Colors.white,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white12,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.lightbulb_outline_rounded, color: Colors.amberAccent, size: 16),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Primary Action: Delay scheduled tube-well watering block.',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        color: Colors.white70,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () {
                    ref.read(aiInitialQueryProvider.notifier).state = "What should I do today?";
                    context.go(MKRoutes.aiAdvisor);
                  },
                  icon: const Icon(Icons.forum_rounded, size: 14, color: Colors.amberAccent),
                  label: const Text(
                    'Ask Prakriti AI',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.bold, color: Colors.amberAccent),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── 3. PRAKRITI SCORE CARD ──
  Widget _buildPrakritiScoreCard(int score, String status) {
    final Color scoreColor = MKColors.scoreColor(score);

    return MKCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ecological Wellness Registry',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Hanken Grotesk',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: MKColors.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Column(
                children: [
                  MKScoreRing(
                    score: score,
                    size: 80,
                    strokeWidth: 8,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Prakriti Score',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: MKColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: scoreColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            score > 75 ? 'Grade A+' : 'Grade B',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: scoreColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Status: $status',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: scoreColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Calculated using green crop canopy volumes and soil organic carbon parameters.',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        color: MKColors.outline,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () => context.go(MKRoutes.lands),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'One-tap details',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: MKColors.primary,
                                ),
                              ),
                              Icon(Icons.keyboard_arrow_right, size: 16, color: MKColors.primary),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            ref.read(aiInitialQueryProvider.notifier).state = "Why is my score decreasing? Explain My Prakriti Score and how to improve it.";
                            context.go(MKRoutes.aiAdvisor);
                          },
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.auto_awesome_rounded, size: 14, color: MKColors.primary),
                              SizedBox(width: 4),
                              Text(
                                'Explain Score',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: MKColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── 4. MY LAND SECTION ──
  Widget _buildMyLandSection(LandHolding? land, double area, String khasra) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'My Land Overview',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: MKColors.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: [
            _buildLandMetricCard('Total Land Area', '$area Hectares', Icons.landscape_rounded, MKColors.primary),
            _buildLandMetricCard('Survey / Khasra', 'Plot $khasra', Icons.badge_outlined, MKColors.tertiary),
            _buildLandMetricCard('Soil Health', '${land?.organicCarbon ?? 0.68}% Carbon', Icons.eco_outlined, MKColors.secondary),
            _buildLandMetricCard('Water Index', '${land?.waterRetentionIndex ?? 74}% Moisture', Icons.water_drop_outlined, Colors.blue),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: TextButton.icon(
                onPressed: () {
                  ref.read(aiInitialQueryProvider.notifier).state = "Explain My Soil Health status and carbon levels";
                  context.go(MKRoutes.aiAdvisor);
                },
                icon: const Icon(Icons.psychology_outlined, size: 16),
                label: const Text(
                  'Explain Soil Health',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Expanded(
              child: TextButton.icon(
                onPressed: () {
                  ref.read(aiInitialQueryProvider.notifier).state = "Recommend next crop for my soil texture and water index";
                  context.go(MKRoutes.aiAdvisor);
                },
                icon: const Icon(Icons.grass_rounded, size: 16),
                label: const Text(
                  'Recommend Next Crop',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLandMetricCard(String label, String value, IconData icon, Color color) {
    return MKCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(fontFamily: 'Inter', fontSize: 11, color: MKColors.outline),
              ),
              Icon(icon, color: color, size: 18),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Hanken Grotesk',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: MKColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  // ── 5. TODAY'S TASKS ──
  Widget _buildTodayTasksSection() {
    final tasks = [
      {'id': 'T1', 'title': 'Upload Wheat Crop Image', 'desc': 'Needed for satellite validation.'},
      {'id': 'T2', 'title': 'Soil Organic Test Due', 'desc': 'Schedule inspection with local auditor.'},
      {'id': 'T3', 'title': 'Delay Irrigating Plot 322', 'desc': 'Conserve groundwater before rains.'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Today\'s Pending Actions',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: MKColors.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children: tasks.map((task) {
            final isCompleted = _completedTasks.contains(task['id']);
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isCompleted ? MKColors.secondary : MKColors.borderGray),
              ),
              child: ListTile(
                leading: IconButton(
                  icon: Icon(
                    isCompleted ? Icons.check_circle_rounded : Icons.radio_button_off_rounded,
                    color: isCompleted ? MKColors.secondary : MKColors.outline,
                    size: 24,
                  ),
                  onPressed: () {
                    setState(() {
                      if (isCompleted) {
                        _completedTasks.remove(task['id']);
                      } else {
                        _completedTasks.add(task['id']!);
                      }
                    });
                  },
                ),
                title: Text(
                  task['title']!,
                  style: TextStyle(
                    fontFamily: 'Hanken Grotesk',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(
                  task['desc']!,
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 11, color: MKColors.outline),
                ),
                trailing: isCompleted
                    ? null
                    : const Icon(Icons.arrow_forward_ios, size: 12, color: MKColors.outline),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ── 6. GOVERNMENT SCHEMES ──
  Widget _buildGovernmentSchemesSection() {
    final allSchemes = ref.watch(govSchemesProvider);
    final schemes = allSchemes.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child: Text(
                'Top Relevant Schemes',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Hanken Grotesk',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: MKColors.onSurface,
                ),
              ),
            ),
            TextButton(
              onPressed: () => context.push(MKRoutes.govSchemes),
              child: const Row(
                children: [
                  Text(
                    'View All',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.bold, color: MKColors.primary),
                  ),
                  Icon(Icons.chevron_right_rounded, color: MKColors.primary, size: 16),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Column(
          children: schemes.map((sch) {
            final isApplied = sch.isApplied;
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: MKColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isApplied ? MKColors.secondary : MKColors.borderGray),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          sch.title,
                          style: const TextStyle(
                            fontFamily: 'Hanken Grotesk',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: MKColors.onSurface,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: MKColors.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          sch.category,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: MKColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sch.titleHindi,
                    style: const TextStyle(
                      fontFamily: 'Hanken Grotesk',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: MKColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    sch.overview,
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: MKColors.outline, height: 1.4),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: isApplied
                        ? null
                        : () {
                            ref.read(govSchemesProvider.notifier).applyScheme(sch.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Applied successfully for ${sch.title}')),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isApplied ? MKColors.secondary : MKColors.primary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 40),
                      elevation: 0,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(isApplied ? 'Application Submitted' : 'Apply Now'),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ── 7. RECENT NOTIFICATIONS TIMELINE ──
  Widget _buildNotificationsSection() {
    final timelineEvents = [
      {'date': '20 June, 2026', 'title': 'Satellite soil moisture audit verified at 74%.'},
      {'date': '18 June, 2026', 'title': 'Khasra boundary verified by Sehore Patwari office.'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Environmental History',
              style: TextStyle(
                fontFamily: 'Hanken Grotesk',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: MKColors.onSurface,
              ),
            ),
            TextButton(
              onPressed: () => context.go(MKRoutes.timeline),
              child: const Row(
                children: [
                  Text(
                    'View All',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.bold, color: MKColors.primary),
                  ),
                  Icon(Icons.chevron_right_rounded, color: MKColors.primary, size: 16),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Column(
          children: timelineEvents.map((event) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: MKColors.borderGray),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Color(0xFFEFF4FF),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.verified_rounded, color: Colors.blueAccent, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event['title']!,
                          style: const TextStyle(
                            fontFamily: 'Hanken Grotesk',
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: MKColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          event['date']!,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 11,
                            color: MKColors.outline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ── 8. QUICK ACTIONS GRID ──
  Widget _buildQuickActionsGrid(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions Portal',
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: MKColors.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.35,
          children: [
            _buildActionTile(
              title: 'View Passport',
              subtitle: 'भूमि पासबुक',
              icon: Icons.portrait_rounded,
              color: MKColors.primary,
              onTap: () => context.go(MKRoutes.lands),
            ),
            _buildActionTile(
              title: 'Ask AI Advisor',
              subtitle: 'सलाहकार',
              icon: Icons.auto_awesome_rounded,
              color: MKColors.tertiary,
              onTap: () => context.go(MKRoutes.aiAdvisor),
            ),
            _buildActionTile(
              title: 'Land Timeline',
              subtitle: 'समयरेखा',
              icon: Icons.history_rounded,
              color: MKColors.secondary,
              onTap: () => context.go(MKRoutes.timeline),
            ),
            _buildActionTile(
              title: 'Eco Rewards',
              subtitle: 'पुरस्कार',
              icon: Icons.military_tech_rounded,
              color: Colors.amber[800]!,
              onTap: () => context.push(MKRoutes.walletDetails),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return MKCard(
      padding: EdgeInsets.zero,
      borderRadius: 16,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Hanken Grotesk',
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: MKColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 10,
                      color: MKColors.outline,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConnectivityCapsule() {
    final state = ref.watch(connectivityProvider);
    Color color;
    String label;
    IconData icon;

    switch (state) {
      case MKConnectivityState.connected:
        color = Colors.green;
        label = 'Connected';
        icon = Icons.wifi_rounded;
        break;
      case MKConnectivityState.workingOffline:
        color = Colors.orange;
        label = 'Offline';
        icon = Icons.wifi_off_rounded;
        break;
      case MKConnectivityState.syncingData:
        color = Colors.blue;
        label = 'Syncing...';
        icon = Icons.sync_rounded;
        break;
    }

    return GestureDetector(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (state == MKConnectivityState.syncingData)
              const SizedBox(
                width: 10,
                height: 10,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.blue),
              )
            else
              Icon(icon, color: color, size: 10),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConnectivityBanner() {
    final state = ref.watch(connectivityProvider);
    if (state == MKConnectivityState.connected) return const SizedBox.shrink();

    final isOffline = state == MKConnectivityState.workingOffline;
    final color = isOffline ? Colors.orange : Colors.blue;
    final icon = isOffline ? Icons.wifi_off_rounded : Icons.sync_rounded;
    final titleText = isOffline ? 'Working Offline (ऑफ़लाइन कार्य)' : 'Syncing Data (डेटा सिंक)...';
    final subText = isOffline
        ? 'Using local database. Pending updates will upload when online.'
        : 'Synchronizing weather alerts, schemes, and land data.';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleText,
                  style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 13, fontWeight: FontWeight.bold, color: color),
                ),
                Text(
                  subText,
                  style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: color.withValues(alpha: 0.8)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
