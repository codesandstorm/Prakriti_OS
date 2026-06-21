import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/core/constants/app_constants.dart';
import '../auth/auth_controller.dart';

/// Mitti Khata Splash Screen
/// Animated government-grade splash with brand reveal.
/// Auto-navigates to onboarding or home after 2.5s.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initialize();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
  }

  Future<void> _initialize() async {
    final auth = context.read<AuthController>();
    await auth.initialize();

    await Future.delayed(MKConstants.splashDuration);

    if (!mounted) return;

    if (!auth.isOnboarded) {
      context.go(MKRoutes.onboarding);
    } else if (auth.isAuthenticated) {
      context.go(MKRoutes.home);
    } else {
      context.go(MKRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MKColors.primary,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF5C3317),
              Color(0xFF8B5E3C),
              Color(0xFF6B4226),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ── Government Emblem ──
                      _GovernmentEmblem()
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 200.ms)
                          .scale(
                            begin: const Offset(0.7, 0.7),
                            end: const Offset(1, 1),
                            duration: 600.ms,
                            curve: Curves.easeOutBack,
                          ),

                      const SizedBox(height: MKSpacing.xxl),

                      // ── App Name ──
                      Column(
                        children: [
                          Text(
                            MKConstants.appName,
                            style: MKTypography.textTheme.headlineLarge
                                ?.copyWith(
                              color: MKColors.onPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 40,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: MKSpacing.xs),
                          Text(
                            MKConstants.appNameHindi,
                            style: MKTypography.textTheme.titleLarge?.copyWith(
                              color: MKColors.onPrimary.withValues(alpha: 0.85),
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      )
                          .animate()
                          .fadeIn(duration: 700.ms, delay: 500.ms)
                          .slideY(
                            begin: 0.3,
                            end: 0,
                            duration: 700.ms,
                            delay: 500.ms,
                            curve: Curves.easeOutCubic,
                          ),

                      const SizedBox(height: MKSpacing.lg),

                      // ── Tagline ──
                      Text(
                        MKConstants.appTagline,
                        style: MKTypography.textTheme.bodyMedium?.copyWith(
                          color: MKColors.onPrimary.withValues(alpha: 0.7),
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 900.ms),

                      const SizedBox(height: MKSpacing.md),

                      // ── Gov Tagline Hindi ──
                      Text(
                        MKConstants.appTaglineHindi,
                        style: MKTypography.textTheme.bodySmall?.copyWith(
                          color: MKColors.onPrimary.withValues(alpha: 0.55),
                          letterSpacing: 0.3,
                        ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 1000.ms),
                    ],
                  ),
                ),
              ),

              // ── Loading indicator ──
              Padding(
                padding: const EdgeInsets.only(bottom: MKSpacing.xxl),
                child: Column(
                  children: [
                    SizedBox(
                      width: 120,
                      child: LinearProgressIndicator(
                        backgroundColor:
                            MKColors.onPrimary.withValues(alpha: 0.2),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          MKColors.onPrimary,
                        ),
                        borderRadius:
                            BorderRadius.circular(MKSpacing.radiusFull),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 1200.ms),

                    const SizedBox(height: MKSpacing.xl),

                    // ── Government logos row ──
                    _GovernmentLogosRow()
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 1400.ms),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Government Emblem (Stylized)
// ─────────────────────────────────────────────
class _GovernmentEmblem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: MKColors.onPrimary.withValues(alpha: 0.12),
        border: Border.all(
          color: MKColors.onPrimary.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer ring
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: MKColors.onPrimary.withValues(alpha: 0.4),
                  width: 1.5,
                ),
              ),
            ),
            // Inner content
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.eco_rounded,
                  color: MKColors.onPrimary,
                  size: 36,
                ),
                Text(
                  'मि.खा.',
                  style: TextStyle(
                    color: MKColors.onPrimary.withValues(alpha: 0.9),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Government Logos Row
// ─────────────────────────────────────────────
class _GovernmentLogosRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const _GovLogo(
          abbrev: 'MP',
          name: 'Madhya Pradesh',
          color: MKColors.govSaffron,
        ),
        Container(
          width: 1,
          height: 32,
          color: MKColors.onPrimary.withValues(alpha: 0.2),
          margin: const EdgeInsets.symmetric(horizontal: MKSpacing.md),
        ),
        const _GovLogo(
          abbrev: 'MeitY',
          name: 'MeitY',
          color: MKColors.onPrimary,
        ),
        Container(
          width: 1,
          height: 32,
          color: MKColors.onPrimary.withValues(alpha: 0.2),
          margin: const EdgeInsets.symmetric(horizontal: MKSpacing.md),
        ),
        const _GovLogo(
          abbrev: 'NITI',
          name: 'NITI Aayog',
          color: MKColors.onPrimary,
        ),
      ],
    );
  }
}

class _GovLogo extends StatelessWidget {
  final String abbrev;
  final String name;
  final Color color;

  const _GovLogo({
    required this.abbrev,
    required this.name,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          abbrev,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
        Text(
          name,
          style: TextStyle(
            color: MKColors.onPrimary.withValues(alpha: 0.55),
            fontSize: 8,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}
