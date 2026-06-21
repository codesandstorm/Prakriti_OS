import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart' as legacy_provider;
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/features/auth/auth_controller.dart';
import 'package:mitti_khata/features/presentation/presentation_provider.dart';

class PresentationScreen extends ConsumerStatefulWidget {
  const PresentationScreen({super.key});

  @override
  ConsumerState<PresentationScreen> createState() => _PresentationScreenState();
}

class _PresentationScreenState extends ConsumerState<PresentationScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    // Keep internal controller sync'd with riverpod state
    final currentSlide = ref.read(presentationProvider).currentSlide;
    _pageController = PageController(initialPage: currentSlide);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onSlideSelect(int index) {
    ref.read(presentationProvider.notifier).setSlide(index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(presentationProvider);
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width > 700;

    return Scaffold(
      backgroundColor: const Color(0xFF140F0D), // Premium warm black / pitch deck surface
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Header ──
            _buildHeader(context),
            
            // ── Main Slide Layout ──
            Expanded(
              child: isWide
                  ? Row(
                      children: [
                        // Left sidebar selector
                        _buildSidebar(state.currentSlide),
                        const VerticalDivider(color: Colors.white12, width: 1),
                        // Main slide content
                        Expanded(
                          child: _buildSlideContent(),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        // Main slide content
                        Expanded(
                          child: _buildSlideContent(),
                        ),
                        const Divider(color: Colors.white12, height: 1),
                        // Bottom horizontal navigation
                        _buildHorizontalSelector(state.currentSlide),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg, vertical: MKSpacing.md),
      decoration: const BoxDecoration(
        color: Color(0xFF1C1614),
        border: Border(bottom: BorderSide(color: Colors.white12, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // MP Govt Saffron & Green Pill
              Container(
                width: 6,
                height: 24,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [MKColors.govSaffron, MKColors.govGreen],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(3)),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MITTI KHATA • EXECUTIVE PITCH',
                    style: MKTypography.textTheme.labelMedium?.copyWith(
                      color: MKColors.inverseOnSurface,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Sovereign Environmental Land Ledger (DPI)',
                    style: TextStyle(color: Colors.white54, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
          OutlinedButton.icon(
            icon: const Icon(Icons.close_rounded, size: 16),
            label: const Text('Exit Pitch'),
            onPressed: () {
              ref.read(presentationProvider.notifier).reset();
              context.go(MKRoutes.login);
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white70,
              side: const BorderSide(color: Colors.white24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(int currentIndex) {
    return Container(
      width: 220,
      color: const Color(0xFF181210),
      child: ListView.builder(
        padding: const EdgeInsets.all(MKSpacing.sm),
        itemCount: _slides.length,
        itemBuilder: (context, index) {
          final isSelected = index == currentIndex;
          return Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Material(
              color: isSelected ? MKColors.primary.withValues(alpha: 0.15) : Colors.transparent,
              borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
              child: ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(MKSpacing.radiusMd)),
                dense: true,
                leading: CircleAvatar(
                  radius: 12,
                  backgroundColor: isSelected ? MKColors.primary : Colors.white10,
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  _slides[index].title,
                  style: MKTypography.textTheme.labelMedium?.copyWith(
                    color: isSelected ? Colors.white : Colors.white54,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
                  ),
                ),
                onTap: () => _onSlideSelect(index),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHorizontalSelector(int currentIndex) {
    return Container(
      height: 70,
      color: const Color(0xFF181210),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: MKSpacing.sm, vertical: MKSpacing.sm),
        itemCount: _slides.length,
        itemBuilder: (context, index) {
          final isSelected = index == currentIndex;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              label: Text('${index + 1}. ${_slides[index].title}'),
              selected: isSelected,
              onSelected: (_) => _onSlideSelect(index),
              selectedColor: MKColors.primary,
              backgroundColor: Colors.white10,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.white70,
                fontSize: 11,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSlideContent() {
    return PageView.builder(
      controller: _pageController,
      onPageChanged: (index) {
        ref.read(presentationProvider.notifier).setSlide(index);
      },
      itemCount: _slides.length,
      itemBuilder: (context, index) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(MKSpacing.xl),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 850),
              child: _slides[index].builder(context, ref),
            ),
          ),
        );
      },
    );
  }

  static final List<SlideData> _slides = [
    // Slide 1: Welcome
    SlideData(
      title: 'Welcome',
      builder: (context, ref) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            // Ashoka emblem placeholder styled premiumly
            Container(
              padding: const EdgeInsets.all(MKSpacing.lg),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: MKColors.primary.withValues(alpha: 0.3), width: 2),
                gradient: LinearGradient(
                  colors: [Colors.amber.withValues(alpha: 0.1), Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: const Icon(Icons.account_balance_rounded, size: 80, color: Color(0xFFFFB74D)),
            ).animate().scale(delay: 100.ms, duration: 400.ms, curve: Curves.easeOutBack),
            const SizedBox(height: MKSpacing.xl),
            Text(
              'मिट्टी खाता',
              style: MKTypography.textTheme.headlineLarge?.copyWith(
                color: MKColors.govSaffron,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
              textAlign: TextAlign.center,
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2, end: 0),
            Text(
              'MITTI KHATA',
              style: MKTypography.textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 6,
              ),
              textAlign: TextAlign.center,
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),
            const SizedBox(height: MKSpacing.md),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white10),
              ),
              child: Text(
                'Sovereign Environmental Land Ledger & Digital Passport',
                style: MKTypography.textTheme.bodyMedium?.copyWith(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
            ).animate().fadeIn(delay: 400.ms),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildBadge('DIGITAL INDIA DPI'),
                const SizedBox(width: 12),
                _buildBadge('SOVEREIGN CARBON'),
                const SizedBox(width: 12),
                _buildBadge('GOVT OF MP'),
              ],
            ).animate().fadeIn(delay: 500.ms),
          ],
        );
      },
    ),

    // Slide 2: Vision
    SlideData(
      title: 'Core Vision',
      builder: (context, ref) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSlideHeader('Our Vision', 'प्रकृति से प्रगति — Progress through conservation'),
            const SizedBox(height: MKSpacing.xl),
            _buildBulletPoint(
              Icons.spa_rounded,
              'Monetizing Conservation',
              'Convert sustainable actions like tree plantation and border agro-forestry into liquid financial rewards.',
            ),
            _buildBulletPoint(
              Icons.layers_rounded,
              'Unified Land Passport',
              'A singular, tamper-proof audit trail containing patwari verification and remote sensing coordinates.',
            ),
            _buildBulletPoint(
              Icons.trending_up_rounded,
              'Financial Inclusivity',
              'Creating sovereign-guaranteed Prakriti Pension DBT pathways for smallholder farming families.',
            ),
          ],
        );
      },
    ),

    // Slide 3: Problem
    SlideData(
      title: 'The Problem',
      builder: (context, ref) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSlideHeader('Current Pain Points', 'Challenges facing rural land conservation verification'),
            const SizedBox(height: MKSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: _buildProblemCard(
                    Icons.history_toggle_off_rounded,
                    'Manual Verification Delay',
                    'Physical audits by officials take months, causing massive leakage, delayed payments, and high administrative overhead.',
                  ),
                ),
                const SizedBox(width: MKSpacing.md),
                Expanded(
                  child: _buildProblemCard(
                    Icons.visibility_off_rounded,
                    'Invisible Ecological Wealth',
                    'Small farmers absorb carbon and preserve water, but lack remote-sensing data or digital tools to verify and trade their credits.',
                  ),
                ),
              ],
            ),
            const SizedBox(height: MKSpacing.md),
            _buildProblemCard(
              Icons.link_off_rounded,
              'Isolated Databases & Systems',
              'Land ownership data, soil nutrient metrics, satellite vegetation indexes, and subsidy payouts reside in disconnected agency silos.',
            ),
          ],
        );
      },
    ),

    // Slide 4: Solution
    SlideData(
      title: 'The Solution',
      builder: (context, ref) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSlideHeader('Mitti Khata Ledger', 'Unified Digital Public Infrastructure (DPI)'),
            const SizedBox(height: MKSpacing.xl),
            Center(
              child: Wrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  _buildSolutionBlock('Land Passport', 'Digital certificates logging Khasra boundary and soil nutrients.'),
                  _buildSolutionBlock('NDVI Remote Auditing', 'Frequent satellite scans detecting green canopy coverage.'),
                  _buildSolutionBlock('Credits System', 'Direct Carbon and Tree incentive tokens saved in Eco Wallet.'),
                  _buildSolutionBlock('Prakriti Pension DBT', 'Guaranteed monthly payouts backed by credit accumulations.'),
                ],
              ),
            ),
          ],
        );
      },
    ),

    // Slide 5: Interactive Demos Portal
    SlideData(
      title: 'Interactive Demos',
      builder: (context, ref) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSlideHeader('Live App Demos', 'Select a journey below to launch and explore in one click'),
            const SizedBox(height: MKSpacing.lg),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 2.2,
              children: [
                _buildDemoLauncher(
                  context,
                  ref,
                  title: 'Farmer Dashboard',
                  subtitle: 'Ramkishan Patel (Yadav)',
                  description: 'Inspect Khasra maps, view soils, and trigger the 10-step simulated plantation story.',
                  personaIndex: 0,
                  targetRoute: MKRoutes.home,
                ),
                _buildDemoLauncher(
                  context,
                  ref,
                  title: 'AI Advisor Chatbot',
                  subtitle: 'Mitti AI Co-pilot',
                  description: 'Ask questions in Hinglish/Hindi regarding soil remediation and border crops.',
                  personaIndex: 0,
                  targetRoute: MKRoutes.aiAdvisor,
                ),
                _buildDemoLauncher(
                  context,
                  ref,
                  title: 'Pension Simulator',
                  subtitle: 'Prakriti Pension DBT',
                  description: 'Simulate Sovereign DBT monthly pensions by adding trees or organic manure.',
                  personaIndex: 0,
                  targetRoute: MKRoutes.pensionSimulator,
                ),
                _buildDemoLauncher(
                  context,
                  ref,
                  title: 'Patwari Officer Portal',
                  subtitle: 'Rajesh Kumar (Block Officer)',
                  description: 'Approve land survey boundary requests and issue physical verification certificates.',
                  personaIndex: 1,
                  targetRoute: MKRoutes.lands,
                ),
              ],
            ),
          ],
        );
      },
    ),

    // Slide 6: Sovereign Impact Dashboard
    SlideData(
      title: 'Impact Dashboard',
      builder: (context, ref) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSlideHeader('Pilot Sovereign Impact', 'Simulated aggregate metrics from Harda Block Pilot'),
            const SizedBox(height: MKSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: _buildImpactCounter(
                    Icons.park_rounded,
                    '1.24M',
                    'Trees Planted & Audited',
                    Colors.green,
                  ),
                ),
                const SizedBox(width: MKSpacing.md),
                Expanded(
                  child: _buildImpactCounter(
                    Icons.opacity_rounded,
                    '142.5M L',
                    'Water Capacity Conserved',
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: MKSpacing.md),
                Expanded(
                  child: _buildImpactCounter(
                    Icons.co2_rounded,
                    '24.9K MT',
                    'Carbon Sequestrated',
                    Colors.amber,
                  ),
                ),
              ],
            ),
            const SizedBox(height: MKSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: _buildSavingsCard(
                    '₹14.8 Crores',
                    'Government Administration Savings',
                    'Leakage prevention and automation of patwari inspection scheduling through satellite scanning indexes.',
                  ),
                ),
                const SizedBox(width: MKSpacing.md),
                Expanded(
                  child: _buildSavingsCard(
                    '7.2 Million',
                    'Mitti Credits Issued',
                    'Digital sovereign incentive tokens distributed directly into verified ecological wallets.',
                  ),
                ),
              ],
            ),
          ],
        );
      },
    ),

    // Slide 7: Future Roadmap
    SlideData(
      title: 'Future Roadmap',
      builder: (context, ref) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSlideHeader('Scaling & Evolution', 'The expansion pathway for digital land registries'),
            const SizedBox(height: MKSpacing.xl),
            _buildRoadmapStep('2026', 'Expand to all 52 districts in Madhya Pradesh, onboarding 5M+ farmers.'),
            _buildRoadmapStep('2027', 'Integrate directly with national Bhu-Naksha maps and PM-KISAN database APIs.'),
            _buildRoadmapStep('2028', 'Issue sovereign ecological green bonds backed by certified Mitti Carbon credits.'),
          ],
        );
      },
    ),
  ];

  static Widget _buildBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24, width: 0.5),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
      ),
    );
  }

  static Widget _buildSlideHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: MKTypography.textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: MKTypography.textTheme.titleMedium?.copyWith(color: MKColors.primary, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        const Divider(color: Colors.white12),
      ],
    );
  }

  static Widget _buildBulletPoint(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: MKSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: MKColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: MKColors.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildProblemCard(IconData icon, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(MKSpacing.md),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1715),
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        border: Border.all(color: Colors.redAccent.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.redAccent, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(color: Colors.white60, fontSize: 12, height: 1.3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildSolutionBlock(String title, String description) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(MKSpacing.md),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF221A17), Color(0xFF1C1513)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        border: Border.all(color: MKColors.primary.withValues(alpha: 0.25)),
        boxShadow: const [
          BoxShadow(color: Colors.black38, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Colors.green, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(color: Colors.white60, fontSize: 12, height: 1.3),
          ),
        ],
      ),
    );
  }

  static Widget _buildDemoLauncher(
    BuildContext context,
    WidgetRef ref, {
    required String title,
    required String subtitle,
    required String description,
    required int personaIndex,
    required String targetRoute,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1715),
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        border: Border.all(color: Colors.white10),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        child: InkWell(
          borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
          onTap: () async {
            // 1. Enable presentation mode
            ref.read(presentationProvider.notifier).setPresentationMode(true);
            
            // 2. Perform Demo Login
            final authController = legacy_provider.Provider.of<AuthController>(context, listen: false);
            final persona = AuthController.demoPersonas[personaIndex];
            await authController.loginAsDemo(persona);
            
            // 3. Jump to route
            if (context.mounted) {
              context.go(targetRoute);
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(MKSpacing.md),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(color: MKColors.primary, fontSize: 11, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: const TextStyle(color: Colors.white54, fontSize: 10, height: 1.3),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.white10,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.launch_rounded, color: Colors.amber, size: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _buildImpactCounter(IconData icon, String value, String label, Color accentColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1412),
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        border: Border.all(color: accentColor.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: accentColor, size: 36),
          const SizedBox(height: 12),
          Text(
            value,
            style: MKTypography.textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 11),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  static Widget _buildSavingsCard(String value, String label, String details) {
    return Container(
      padding: const EdgeInsets.all(MKSpacing.md),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1715),
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(color: Colors.greenAccent, fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            details,
            style: const TextStyle(color: Colors.white60, fontSize: 11, height: 1.3),
          ),
        ],
      ),
    );
  }

  static Widget _buildRoadmapStep(String year, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: MKSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: MKColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              year,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class SlideData {
  final String title;
  final Widget Function(BuildContext context, WidgetRef ref) builder;

  SlideData({required this.title, required this.builder});
}
