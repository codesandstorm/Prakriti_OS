import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import '../auth/auth_controller.dart';
import 'package:mitti_khata/shared/components/buttons/mk_button.dart';

/// Onboarding Page Data Model
class _OnboardingData {
  final String title;
  final String titleHindi;
  final String description;
  final String descriptionHindi;
  final IconData icon;
  final List<Color> gradientColors;
  final List<_FeaturePoint> features;

  const _OnboardingData({
    required this.title,
    required this.titleHindi,
    required this.description,
    required this.descriptionHindi,
    required this.icon,
    required this.gradientColors,
    required this.features,
  });
}

class _FeaturePoint {
  final IconData icon;
  final String text;

  const _FeaturePoint({required this.icon, required this.text});
}

/// Mitti Khata Onboarding Screen
/// 3 pages introducing core concepts to farmers.
/// Designed for semi-literate users — heavy illustration, minimal text.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<_OnboardingData> _pages = [
    _OnboardingData(
      title: 'Your Land\'s Story',
      titleHindi: 'आपकी ज़मीन की कहानी',
      description:
          'Every piece of land has a health story. Mitti Khata reads it for you '
          '— soil, water, vegetation, and more.',
      descriptionHindi:
          'हर ज़मीन की एक सेहत की कहानी होती है। मिट्टी खाता इसे पढ़ता है।',
      icon: Icons.landscape_rounded,
      gradientColors: [Color(0xFF5C3317), Color(0xFF8B5E3C)],
      features: [
        _FeaturePoint(icon: Icons.eco_rounded, text: 'Soil Health Score'),
        _FeaturePoint(icon: Icons.water_drop_rounded, text: 'Water Level'),
        _FeaturePoint(icon: Icons.park_rounded, text: 'Vegetation Index'),
      ],
    ),
    _OnboardingData(
      title: 'Understand Your Score',
      titleHindi: 'अपना स्कोर समझें',
      description:
          'Your Prakriti Score (0–100) shows the health of your land. '
          'Higher is better. We tell you exactly why and how to improve.',
      descriptionHindi:
          'प्रकृति स्कोर (0–100) आपकी ज़मीन की सेहत दिखाता है। '
          'ज़्यादा स्कोर, बेहतर ज़मीन।',
      icon: Icons.analytics_rounded,
      gradientColors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
      features: [
        _FeaturePoint(
            icon: Icons.trending_up_rounded, text: 'Track improvements'),
        _FeaturePoint(icon: Icons.compare_rounded, text: 'Compare with peers'),
        _FeaturePoint(
            icon: Icons.lightbulb_rounded, text: 'Get smart suggestions'),
      ],
    ),
    _OnboardingData(
      title: 'Earn for Every Action',
      titleHindi: 'हर काम पर इनाम',
      description:
          'Plant trees, save water, avoid burning — earn Mitti Credits for every '
          'environmental action. Build your Prakriti Pension for retirement.',
      descriptionHindi:
          'पेड़ लगाओ, पानी बचाओ, जलाओ मत — हर काम पर मिट्टी क्रेडिट कमाओ।',
      icon: Icons.monetization_on_rounded,
      gradientColors: [Color(0xFF004A96), Color(0xFF1565C0)],
      features: [
        _FeaturePoint(
            icon: Icons.currency_rupee_rounded, text: 'Real money rewards'),
        _FeaturePoint(
            icon: Icons.savings_rounded, text: 'Prakriti Pension fund'),
        _FeaturePoint(
            icon: Icons.account_balance_rounded, text: 'Government schemes'),
      ],
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _finish();
    }
  }

  void _finish() async {
    await context.read<AuthController>().completeOnboarding();
    if (mounted) context.go(MKRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MKColors.surface,
      body: Column(
        children: [
          // ── Page View ──
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                return _OnboardingPage(
                  data: _pages[index],
                  isActive: _currentPage == index,
                );
              },
            ),
          ),

          // ── Bottom Navigation ──
          _OnboardingBottom(
            currentPage: _currentPage,
            totalPages: _pages.length,
            onNext: _nextPage,
            onSkip: _finish,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Single Onboarding Page
// ─────────────────────────────────────────────
class _OnboardingPage extends StatelessWidget {
  final _OnboardingData data;
  final bool isActive;

  const _OnboardingPage({required this.data, required this.isActive});

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [
        // ── Illustration Area ──
        Container(
          height: MediaQuery.sizeOf(context).height * 0.45,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: data.gradientColors,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(MKSpacing.radiusXxl),
            ),
          ),
          child: SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Main icon
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.3),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      data.icon,
                      size: 64,
                      color: Colors.white,
                    ),
                  )
                      .animate(target: isActive ? 1 : 0)
                      .scale(
                        begin: const Offset(0.8, 0.8),
                        end: const Offset(1, 1),
                        duration: 500.ms,
                        curve: Curves.easeOutBack,
                      )
                      .fadeIn(),

                  const SizedBox(height: MKSpacing.xl),

                  // Features row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: data.features.map((f) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: MKSpacing.sm),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(f.icon, size: 22, color: Colors.white),
                            ),
                            const SizedBox(height: MKSpacing.xs),
                            Text(
                              f.text,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  )
                      .animate(target: isActive ? 1 : 0)
                      .fadeIn(delay: 200.ms, duration: 400.ms)
                      .slideY(begin: 0.2, end: 0),
                ],
              ),
            ),
          ),
        ),

        // ── Text Content ──
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              MKSpacing.xl,
              MKSpacing.xl,
              MKSpacing.xl,
              MKSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.titleHindi,
                  style: MKTypography.textTheme.titleMedium?.copyWith(
                    color: MKColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                )
                    .animate(target: isActive ? 1 : 0)
                    .fadeIn(delay: 100.ms)
                    .slideX(begin: 0.1, end: 0),

                const SizedBox(height: MKSpacing.sm),

                Text(
                  data.title,
                  style: MKTypography.textTheme.headlineMedium,
                )
                    .animate(target: isActive ? 1 : 0)
                    .fadeIn(delay: 150.ms)
                    .slideX(begin: 0.1, end: 0),

                const SizedBox(height: MKSpacing.md),

                Text(
                  data.descriptionHindi,
                  style: MKTypography.textTheme.bodyLarge?.copyWith(
                    color: MKColors.onSurfaceVariant,
                    height: 1.6,
                    fontSize: 16,
                  ),
                )
                    .animate(target: isActive ? 1 : 0)
                    .fadeIn(delay: 200.ms)
                    .slideY(begin: 0.1, end: 0),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Bottom Navigation Row
// ─────────────────────────────────────────────
class _OnboardingBottom extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const _OnboardingBottom({
    required this.currentPage,
    required this.totalPages,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final isLast = currentPage == totalPages - 1;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        MKSpacing.xl,
        MKSpacing.md,
        MKSpacing.xl,
        MKSpacing.lg + bottomPadding,
      ),
      child: Column(
        children: [
          // Page dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(totalPages, (index) {
              final isActive = index == currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 28 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isActive
                      ? MKColors.primary
                      : MKColors.outline.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
                ),
              );
            }),
          ),

          const SizedBox(height: MKSpacing.lg),

          // Action buttons
          Row(
            children: [
              if (!isLast)
                MKOutlineButton(
                  label: 'Skip',
                  onPressed: onSkip,
                  fullWidth: false,
                ),
              if (!isLast) const SizedBox(width: MKSpacing.md),
              Expanded(
                child: MKPrimaryButton(
                  label: isLast ? 'Get Started' : 'Next',
                  onPressed: onNext,
                  icon: isLast ? Icons.arrow_forward_rounded : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
