import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/core/constants/app_constants.dart';

/// Mitti Khata Login Screen
/// Auth method selector — farmer/officer/demo choice.
/// Calm and trustworthy first impression.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final topPadding = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: MKColors.surface,
      body: CustomScrollView(
        slivers: [
          // ── Hero Header ──
          SliverToBoxAdapter(
            child: _LoginHeader(topPadding: topPadding),
          ),

          // ── Auth Method Cards ──
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              MKSpacing.md,
              MKSpacing.xl,
              MKSpacing.md,
              MKSpacing.md,
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  'Login as',
                  style: MKTypography.textTheme.titleMedium?.copyWith(
                    color: MKColors.onSurfaceVariant,
                  ),
                ).animate().fadeIn(delay: 400.ms),

                const SizedBox(height: MKSpacing.md),

                // ── Farmer Login ──
                _AuthMethodCard(
                  icon: Icons.agriculture_rounded,
                  title: 'Farmer',
                  titleHindi: 'किसान',
                  description: 'Login with Aadhaar or Phone Number',
                  gradientColors: const [
                    Color(0xFF5C3317),
                    Color(0xFF8B5E3C),
                  ],
                  onTap: () => context.push(MKRoutes.farmerLogin),
                  delay: 500,
                ),

                const SizedBox(height: MKSpacing.md),

                // ── Officer Login ──
                _AuthMethodCard(
                  icon: Icons.badge_rounded,
                  title: 'Agriculture Officer',
                  titleHindi: 'कृषि अधिकारी',
                  description: 'Login with Officer ID and Department PIN',
                  gradientColors: const [
                    Color(0xFF1B5E20),
                    Color(0xFF388E3C),
                  ],
                  onTap: () => context.push(MKRoutes.officerLogin),
                  delay: 650,
                ),

                const SizedBox(height: MKSpacing.md),

                // ── Demo Login ──
                const _DemoCard(delay: 800),

                const SizedBox(height: MKSpacing.xl),
              ]),
            ),
          ),

          // ── Government Footer ──
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                MKSpacing.md,
                0,
                MKSpacing.md,
                MKSpacing.lg + bottomPadding,
              ),
              child: _GovernmentFooter(),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Hero Header
// ─────────────────────────────────────────────
class _LoginHeader extends StatelessWidget {
  final double topPadding;

  const _LoginHeader({required this.topPadding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        MKSpacing.xl,
        topPadding + MKSpacing.xxl,
        MKSpacing.xl,
        MKSpacing.xxl,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFF1E8),
            Color(0xFFFFE0CC),
          ],
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(MKSpacing.radiusXxl),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo + name
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [MKColors.primary, MKColors.secondary],
                  ),
                  borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                  boxShadow: [
                    BoxShadow(
                      color: MKColors.primary.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.eco_rounded,
                  color: MKColors.onPrimary,
                  size: 28,
                ),
              ),
              const SizedBox(width: MKSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MKConstants.appName,
                    style: MKTypography.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: MKColors.primary,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    MKConstants.appNameHindi,
                    style: MKTypography.textTheme.bodySmall?.copyWith(
                      color: MKColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ).animate().fadeIn(duration: 500.ms),

          const SizedBox(height: MKSpacing.xl),

          Text(
            'नमस्ते 🙏',
            style: MKTypography.textTheme.headlineLarge?.copyWith(
              color: MKColors.primary,
              fontWeight: FontWeight.w800,
            ),
          ).animate().fadeIn(delay: 150.ms).slideY(begin: 0.2, end: 0),

          const SizedBox(height: MKSpacing.sm),

          Text(
            'Your land\'s environmental passport awaits.',
            style: MKTypography.textTheme.bodyLarge?.copyWith(
              color: MKColors.onSurfaceVariant,
            ),
          ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.1, end: 0),

          const SizedBox(height: MKSpacing.xs),

          Text(
            'आपकी ज़मीन का पर्यावरण पासपोर्ट आपका इंतजार कर रहा है।',
            style: MKTypography.textTheme.bodyMedium?.copyWith(
              color: MKColors.onSurfaceVariant.withValues(alpha: 0.7),
            ),
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Auth Method Card
// ─────────────────────────────────────────────
class _AuthMethodCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String titleHindi;
  final String description;
  final List<Color> gradientColors;
  final VoidCallback onTap;
  final int delay;

  const _AuthMethodCard({
    required this.icon,
    required this.title,
    required this.titleHindi,
    required this.description,
    required this.gradientColors,
    required this.onTap,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                gradientColors[0].withValues(alpha: 0.08),
                gradientColors[1].withValues(alpha: 0.04),
              ],
            ),
            borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
            border: Border.all(
              color: gradientColors[0].withValues(alpha: 0.2),
              width: 1.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(MKSpacing.lg),
            child: Row(
              children: [
                // Icon
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                    boxShadow: [
                      BoxShadow(
                        color: gradientColors[0].withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: Colors.white, size: MKSpacing.iconLg),
                ),

                const SizedBox(width: MKSpacing.md),

                // Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titleHindi,
                        style: MKTypography.textTheme.labelMedium?.copyWith(
                          color: gradientColors[0],
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        title,
                        style: MKTypography.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: MKTypography.textTheme.bodySmall?.copyWith(
                          color: MKColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: gradientColors[0].withValues(alpha: 0.6),
                ),
              ],
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: delay))
        .slideX(begin: 0.1, end: 0, delay: Duration(milliseconds: delay));
  }
}

// ─────────────────────────────────────────────
// Demo Card
// ─────────────────────────────────────────────
class _DemoCard extends StatelessWidget {
  final int delay;

  const _DemoCard({required this.delay});

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
      color: MKColors.surfaceContainerHigh,
      child: InkWell(
        onTap: () => context.push(MKRoutes.demoLogin),
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        child: Padding(
          padding: const EdgeInsets.all(MKSpacing.md),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: MKColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                ),
                child: const Icon(
                  Icons.play_circle_outline_rounded,
                  color: MKColors.onSurfaceVariant,
                  size: 28,
                ),
              ),
              const SizedBox(width: MKSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Demo Mode',
                      style: MKTypography.textTheme.titleSmall,
                    ),
                    Text(
                      'Explore without an account',
                      style: MKTypography.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: MKColors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: delay));
  }
}

// ─────────────────────────────────────────────
// Government Footer
// ─────────────────────────────────────────────
class _GovernmentFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        const SizedBox(height: MKSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.verified_rounded,
              size: 14,
              color: MKColors.govGreen,
            ),
            const SizedBox(width: MKSpacing.xs),
            Text(
              'An initiative by Government of Madhya Pradesh',
              style: MKTypography.textTheme.labelSmall?.copyWith(
                color: MKColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: MKSpacing.xs),
        Text(
          'मध्य प्रदेश सरकार की एक पहल',
          style: MKTypography.textTheme.labelSmall?.copyWith(
            color: MKColors.onSurfaceVariant.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: MKSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shield_rounded, size: 12, color: MKColors.outline),
            const SizedBox(width: 4),
            Text(
              'Your data is safe and private',
              style: MKTypography.textTheme.labelSmall?.copyWith(
                color: MKColors.outline,
              ),
            ),
          ],
        ),
      ],
    ).animate().fadeIn(delay: 1000.ms);
  }
}
