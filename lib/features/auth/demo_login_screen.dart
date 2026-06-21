import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/shared/components/navigation/mk_app_bar.dart';
import 'auth_controller.dart';

/// Demo Login Screen
/// Select a pre-configured persona to explore the app.
class DemoLoginScreen extends StatelessWidget {
  const DemoLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final auth = context.watch<AuthController>();

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: const MKAppBar(title: 'Demo Mode', showBackButton: true),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          MKSpacing.md,
          MKSpacing.xl,
          MKSpacing.md,
          MKSpacing.xl + bottomPadding,
        ),
        children: [
          // Header
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: MKColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                ),
                child: const Icon(
                  Icons.play_circle_rounded,
                  color: MKColors.onSurfaceVariant,
                  size: 36,
                ),
              ),
              const SizedBox(height: MKSpacing.lg),
              Text(
                'डेमो मोड',
                style: MKTypography.textTheme.titleMedium?.copyWith(
                  color: MKColors.primary,
                ),
              ),
              const SizedBox(height: MKSpacing.xs),
              Text(
                'Explore Mitti Khata',
                style: MKTypography.textTheme.headlineMedium,
              ),
              const SizedBox(height: MKSpacing.sm),
              Text(
                'Select a persona to explore the app without creating an account. '
                'All data is simulated.',
                style: MKTypography.textTheme.bodyLarge?.copyWith(
                  color: MKColors.onSurfaceVariant,
                ),
              ),
            ],
          ).animate().fadeIn().slideY(begin: 0.1, end: 0),

          const SizedBox(height: MKSpacing.lg),

          // ── Pitch Presentation Launcher Card ──
          Material(
            borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
            color: Colors.transparent,
            child: InkWell(
              onTap: () => context.push(MKRoutes.presentation),
              borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
              child: Ink(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFFFECE0), // Light warm saffron
                      Color(0xFFE8F5E9), // Light green
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
                  border: Border.all(
                    color: MKColors.primary.withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(MKSpacing.lg),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.insights_rounded,
                          color: MKColors.govSaffron,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: MKSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'पिच और प्रेजेंटेशन मोड',
                              style: MKTypography.textTheme.labelMedium?.copyWith(
                                color: MKColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Executive Presentation Mode',
                              style: MKTypography.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Designed for judges. A structured 5-minute slide deck with live sovereign impact dashboards and one-click app portal shortcuts.',
                              style: MKTypography.textTheme.bodySmall?.copyWith(
                                color: MKColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 16,
                        color: MKColors.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ).animate().fadeIn(delay: 150.ms).slideY(begin: 0.05, end: 0),

          const SizedBox(height: MKSpacing.xl),

          Text(
            'Choose a persona',
            style: MKTypography.textTheme.titleSmall?.copyWith(
              color: MKColors.onSurfaceVariant,
              letterSpacing: 0.5,
            ),
          ).animate().fadeIn(delay: 200.ms),

          const SizedBox(height: MKSpacing.md),

          // Persona cards
          ...AuthController.demoPersonas.asMap().entries.map((entry) {
            final index = entry.key;
            final persona = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: MKSpacing.md),
              child: _PersonaCard(
                persona: persona,
                isLoading: auth.isLoading && auth.selectedPersona == persona,
                onTap: () async {
                  await context.read<AuthController>().loginAsDemo(persona);
                  if (context.mounted) context.go(MKRoutes.home);
                },
                delay: 300 + (index * 150),
              ),
            );
          }),

          const SizedBox(height: MKSpacing.lg),

          // Note
          Container(
            padding: const EdgeInsets.all(MKSpacing.md),
            decoration: BoxDecoration(
              color: MKColors.warningContainer,
              borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  size: 18,
                  color: MKColors.warning,
                ),
                const SizedBox(width: MKSpacing.sm),
                Expanded(
                  child: Text(
                    'Demo mode uses simulated data. No real data is created or stored.',
                    style: MKTypography.textTheme.bodySmall?.copyWith(
                      color: MKColors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 800.ms),
        ],
      ),
    );
  }
}

class _PersonaCard extends StatelessWidget {
  final DemoPersona persona;
  final bool isLoading;
  final VoidCallback onTap;
  final int delay;

  const _PersonaCard({
    required this.persona,
    required this.isLoading,
    required this.onTap,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final isOfficer = persona.role.contains('Officer');

    return Material(
      borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
        child: Ink(
          decoration: BoxDecoration(
            color: MKColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(MKSpacing.radiusLg),
            border: Border.all(
              color: MKColors.outlineVariant,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: MKColors.shadow.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(MKSpacing.lg),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: MKSpacing.avatarLg,
                  height: MKSpacing.avatarLg,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isOfficer
                          ? [
                              const Color(0xFF1B5E20),
                              const Color(0xFF388E3C),
                            ]
                          : [
                              MKColors.primary,
                              const Color(0xFFB87D5A),
                            ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      persona.avatarInitials,
                      style: MKTypography.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: MKSpacing.md),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        persona.nameHindi,
                        style: MKTypography.textTheme.labelMedium?.copyWith(
                          color: MKColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        persona.name,
                        style: MKTypography.textTheme.titleMedium,
                      ),
                      const SizedBox(height: MKSpacing.xs),
                      Text(
                        persona.role,
                        style: MKTypography.textTheme.bodySmall?.copyWith(
                          color: MKColors.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        persona.district,
                        style: MKTypography.textTheme.bodySmall?.copyWith(
                          color: MKColors.onSurfaceVariant,
                        ),
                      ),

                      if (!isOfficer) ...[
                        const SizedBox(height: MKSpacing.sm),
                        Row(
                          children: [
                            _MiniStat(
                              label: 'Score',
                              value: '${persona.praktitiScore}',
                              color: MKColors.scoreColor(persona.praktitiScore),
                            ),
                            const SizedBox(width: MKSpacing.md),
                            _MiniStat(
                              label: 'Credits',
                              value: '${persona.credits}',
                              color: MKColors.creditGold,
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                // Loading or arrow
                if (isLoading)
                  const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  )
                else
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: MKColors.onSurfaceVariant,
                  ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: Duration(milliseconds: delay)).slideX(
          begin: 0.05,
          end: 0,
          delay: Duration(milliseconds: delay),
        );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: MKSpacing.sm,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: MKTypography.textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            ' $label',
            style: MKTypography.textTheme.labelSmall?.copyWith(
              color: MKColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
