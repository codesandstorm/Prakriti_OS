import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/shared/components/navigation/mk_app_bar.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import 'package:mitti_khata/shared/components/buttons/mk_button.dart';
import 'package:mitti_khata/features/profile/farmer_profile_provider.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';

import 'wallet_provider.dart';
import 'pension_provider.dart';
import 'schemes_provider.dart';
import 'achievements_provider.dart';

/// More Screen
/// Credits wallet, Prakriti Pension, Government Schemes, and links to settings.
class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: const MKAppBar(
        title: 'More',
        subtitle: 'अधिक',
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Farmer Identity & Benefits Hero Header ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                MKSpacing.md,
                MKSpacing.lg,
                MKSpacing.md,
                0,
              ),
              child: const _IdentityHeroHeader(),
            ),
          ),

          // ── Credits Wallet ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                MKSpacing.md,
                MKSpacing.lg,
                MKSpacing.md,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mitti Credits', style: MKTypography.sectionLabel),
                  const SizedBox(height: MKSpacing.sm),
                  const _CreditsWalletCard(),
                ],
              ).animate().fadeIn(duration: 400.ms),
            ),
          ),

          // ── Prakriti Pension ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                MKSpacing.md,
                MKSpacing.lg,
                MKSpacing.md,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Prakriti Pension', style: MKTypography.sectionLabel),
                  const SizedBox(height: MKSpacing.sm),
                  const _PensionCard(),
                ],
              ).animate().fadeIn(delay: 150.ms),
            ),
          ),

          // ── Achievements Row ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                MKSpacing.md,
                MKSpacing.lg,
                MKSpacing.md,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ecology Achievements', style: MKTypography.sectionLabel),
                  const SizedBox(height: MKSpacing.sm),
                  const _AchievementsRowCard(),
                ],
              ).animate().fadeIn(delay: 200.ms),
            ),
          ),

          // ── Government Schemes ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                MKSpacing.md,
                MKSpacing.lg,
                MKSpacing.md,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Government Schemes', style: MKTypography.sectionLabel),
                  const SizedBox(height: MKSpacing.sm),
                  const _SchemesPreviewCard(),
                ],
              ).animate().fadeIn(delay: 300.ms),
            ),
          ),

          // ── Menu Items ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                MKSpacing.md,
                MKSpacing.lg,
                MKSpacing.md,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Quick Links', style: MKTypography.sectionLabel),
                  const SizedBox(height: MKSpacing.sm),
                  _MenuGrid(context: context),
                ],
              ).animate().fadeIn(delay: 450.ms),
            ),
          ),

          // ── App Info ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                MKSpacing.md,
                MKSpacing.xl,
                MKSpacing.md,
                120.0,
              ),
              child: const _AppInfoFooter().animate().fadeIn(delay: 600.ms),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Credits Wallet Card
// ─────────────────────────────────────────────
class _CreditsWalletCard extends ConsumerWidget {
  const _CreditsWalletCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balance = ref.watch(walletBalanceProvider);

    return MKGradientCard(
      colors: const [Color(0xFF5C3317), Color(0xFF7A4528)],
      padding: const EdgeInsets.all(MKSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Balance
          Row(
            children: [
              const Icon(
                Icons.monetization_on_rounded,
                color: MKColors.creditGold,
                size: 32,
              ),
              const SizedBox(width: MKSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Balance',
                    style: MKTypography.textTheme.bodySmall?.copyWith(
                      color: Colors.white60,
                    ),
                  ),
                  Text(
                    '$balance Credits',
                    style: MKTypography.textTheme.headlineSmall?.copyWith(
                      color: MKColors.creditGold,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: MKSpacing.md,
                  vertical: MKSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: MKColors.creditGold.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
                  border: Border.all(
                    color: MKColors.creditGold.withValues(alpha: 0.4),
                    width: 1,
                  ),
                ),
                child: Text(
                  '≈ ₹${(balance * 10).toStringAsFixed(2)}',
                  style: MKTypography.textTheme.labelMedium?.copyWith(
                    color: MKColors.creditGold,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: MKSpacing.lg),

          // Season stats
          Row(
            children: [
              Expanded(
                child: _CreditStat(
                  label: 'Earned (Season)',
                  value: '${balance + 135}',
                  icon: Icons.add_circle_rounded,
                  color: Colors.greenAccent,
                ),
              ),
              const Expanded(
                child: _CreditStat(
                  label: 'Redeemed',
                  value: '135',
                  icon: Icons.remove_circle_rounded,
                  color: Colors.orangeAccent,
                ),
              ),
              const Expanded(
                child: _CreditStat(
                  label: 'In Pension',
                  value: '1,200',
                  icon: Icons.savings_rounded,
                  color: Colors.lightBlueAccent,
                ),
              ),
            ],
          ),

          const SizedBox(height: MKSpacing.lg),

          // Redeem options
          Text(
            'Redeem Options',
            style: MKTypography.textTheme.labelMedium?.copyWith(
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: MKSpacing.sm),
          const Wrap(
            spacing: MKSpacing.sm,
            runSpacing: MKSpacing.sm,
            children: [
              _RedeemChip(label: 'Fertilizer Discount', credits: '50 cr'),
              _RedeemChip(label: 'Loan Interest Waiver', credits: '100 cr'),
              _RedeemChip(label: 'Insurance Premium', credits: '200 cr'),
              _RedeemChip(label: 'Transfer to Bank', credits: '500 cr'),
            ],
          ),
          const SizedBox(height: MKSpacing.md),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    context.push(MKRoutes.walletDetails);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.4),
                    ),
                    minimumSize: const Size.fromHeight(MKSpacing.minTouchTarget),
                  ),
                  child: const Text('View Ledger'),
                ),
              ),
              const SizedBox(width: MKSpacing.sm),
              Expanded(
                child: FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Redemption successful via DBT!'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: MKColors.creditGold,
                    foregroundColor: Colors.black87,
                    minimumSize: const Size.fromHeight(MKSpacing.minTouchTarget),
                  ),
                  child: const Text('Redeem Now'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CreditStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _CreditStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: MKTypography.textTheme.titleSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: MKTypography.textTheme.labelSmall?.copyWith(
            color: Colors.white60,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _RedeemChip extends StatelessWidget {
  final String label;
  final String credits;

  const _RedeemChip({required this.label, required this.credits});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: MKSpacing.sm,
          vertical: MKSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Text(
          '$label • $credits',
          style: MKTypography.textTheme.labelSmall?.copyWith(
            color: Colors.white70,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Pension Card
// ─────────────────────────────────────────────
class _PensionCard extends ConsumerWidget {
  const _PensionCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pensionState = ref.watch(pensionSimProvider);
    final simulatedPayout = 1000.0 + pensionState.simulatedPensionIncrease;

    return MKCard(
      color: const Color(0xFFF0F7FF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [MKColors.tertiary, Color(0xFF1976D2)],
                  ),
                  borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                ),
                child: const Icon(
                  Icons.savings_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: MKSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Prakriti Pension',
                      style: MKTypography.textTheme.titleMedium,
                    ),
                    Text(
                      '${1200 + pensionState.simulatedCreditsEarned.toInt()} Units accumulated',
                      style: MKTypography.textTheme.bodyMedium?.copyWith(
                        color: MKColors.tertiary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: MKSpacing.sm,
                  vertical: MKSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: MKColors.tertiaryContainer,
                  borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
                ),
                child: Text(
                  '≈ ₹${simulatedPayout.toInt()}/mo',
                  style: MKTypography.textTheme.labelMedium?.copyWith(
                    color: MKColors.tertiary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: MKSpacing.lg),

          // Projection bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Progress to goal (20,000 units)',
                    style: MKTypography.textTheme.bodySmall,
                  ),
                  Text(
                    '${((1200 + pensionState.simulatedCreditsEarned) / 200).toStringAsFixed(1)}%',
                    style: MKTypography.textTheme.labelMedium?.copyWith(
                      color: MKColors.tertiary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: MKSpacing.xs),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: (1200 + pensionState.simulatedCreditsEarned) / 20000),
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => LinearProgressIndicator(
                  value: v,
                  backgroundColor: MKColors.tertiary.withValues(alpha: 0.12),
                  valueColor: const AlwaysStoppedAnimation(MKColors.tertiary),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
                ),
              ),
            ],
          ),

          const SizedBox(height: MKSpacing.md),

          // Projection info banner
          Container(
            padding: const EdgeInsets.all(MKSpacing.md),
            decoration: BoxDecoration(
              color: MKColors.tertiaryContainer.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.trending_up_rounded,
                  color: MKColors.tertiary,
                  size: 20,
                ),
                const SizedBox(width: MKSpacing.sm),
                Expanded(
                  child: Text(
                    'Projected: ₹${simulatedPayout.toInt()}/month at age 60 (15 years away)',
                    style: MKTypography.textTheme.bodySmall?.copyWith(
                      color: MKColors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: MKSpacing.md),

          MKOutlineButton(
            label: 'View Pension Plan',
            onPressed: () {
              context.push(MKRoutes.pensionSimulator);
            },
            icon: Icons.open_in_new_rounded,
            borderColor: MKColors.tertiary,
            foregroundColor: MKColors.tertiary,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Achievements Row Card
// ─────────────────────────────────────────────
class _AchievementsRowCard extends ConsumerWidget {
  const _AchievementsRowCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final achievements = ref.watch(achievementsProvider);
    final unlocked = achievements.where((ach) => ach.isUnlocked).toList();

    return MKCard(
      padding: const EdgeInsets.all(MKSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Unlocked Badges (अनलॉक मेडल)',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MKTypography.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${unlocked.length} Unlocked',
                style: const TextStyle(
                  color: MKColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: MKSpacing.md),
          SizedBox(
            height: 76,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: achievements.length > 6 ? 6 : achievements.length,
              itemBuilder: (context, index) {
                final ach = achievements[index];
                return Opacity(
                  opacity: ach.isUnlocked ? 1.0 : 0.35,
                  child: Container(
                    margin: const EdgeInsets.only(right: MKSpacing.md),
                    width: 76,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: ach.isUnlocked 
                                ? MKColors.secondaryContainer 
                                : Colors.grey.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: ach.isUnlocked ? MKColors.secondary : Colors.transparent,
                              width: 1.5,
                            ),
                          ),
                          child: Icon(
                            ach.isUnlocked ? Icons.verified_rounded : Icons.lock_rounded,
                            color: ach.isUnlocked ? MKColors.onSecondaryContainer : Colors.grey,
                            size: 18,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ach.title,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: ach.isUnlocked ? FontWeight.bold : FontWeight.normal,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Schemes Preview Card
// ─────────────────────────────────────────────
class _SchemesPreviewCard extends ConsumerWidget {
  const _SchemesPreviewCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final schemes = ref.watch(govSchemesProvider);
    final previewSchemes = schemes.take(4).toList();

    return MKCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ...previewSchemes.asMap().entries.map((e) {
            final scheme = e.value;
            final isLast = e.key == previewSchemes.length - 1;
            return Column(
              children: [
                ListTile(
                  leading: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: MKColors.govGreen.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
                    ),
                    child: const Icon(
                      Icons.account_balance_rounded,
                      color: MKColors.govGreen,
                      size: 22,
                    ),
                  ),
                  title: Text(
                    scheme.title,
                    style: MKTypography.textTheme.titleSmall,
                  ),
                  subtitle: Text(
                    '${scheme.titleHindi} • ${scheme.incentiveText}',
                    style: MKTypography.textTheme.bodySmall,
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: MKSpacing.sm,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: (scheme.isApplied ? MKColors.success : MKColors.warning).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
                    ),
                    child: Text(
                      scheme.isApplied ? 'Enrolled' : 'Eligible',
                      style: MKTypography.textTheme.labelSmall?.copyWith(
                        color: scheme.isApplied ? MKColors.success : MKColors.warning,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  onTap: () {
                    context.push(MKRoutes.govSchemes);
                  },
                ),
                if (!isLast) const Divider(height: 1, indent: 64),
              ],
            );
          }),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(
              Icons.grid_view_rounded,
              color: MKColors.primary,
            ),
            title: Text(
              'Browse All Government Schemes',
              style: MKTypography.textTheme.titleSmall?.copyWith(
                color: MKColors.primary,
              ),
            ),
            subtitle: Text(
              '${schemes.length} schemes available for you',
              style: MKTypography.textTheme.bodySmall,
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: MKColors.primary,
            ),
            onTap: () {
              context.push(MKRoutes.govSchemes);
            },
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Menu Grid
// ─────────────────────────────────────────────
class _MenuGrid extends StatelessWidget {
  final BuildContext context;

  const _MenuGrid({required this.context});

  @override
  Widget build(BuildContext _) {
    final items = [
      _MenuItem(
        icon: Icons.settings_rounded,
        label: 'Settings',
        labelHindi: 'सेटिंग्स',
        onTap: () => context.push(MKRoutes.settings),
      ),
      _MenuItem(
        icon: Icons.card_membership_rounded,
        label: 'Certificates',
        labelHindi: 'प्रमाण पत्र',
        onTap: () => context.push(MKRoutes.certificateGenerator),
      ),
      _MenuItem(
        icon: Icons.cloud_done_rounded,
        label: 'Eco Vault',
        labelHindi: 'दस्तावेज़ लॉकर',
        onTap: () => context.push(MKRoutes.documentVault),
      ),
      _MenuItem(
        icon: Icons.share_rounded,
        label: 'Share Land\nReport',
        labelHindi: 'रिपोर्ट',
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Land Report share sheet opened!')),
          );
        },
      ),
      _MenuItem(
        icon: Icons.people_rounded,
        label: 'Peer Compare',
        labelHindi: 'तुलना',
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Top Green Farmer rankings: Ramkishan (Sehore) #1')),
          );
        },
      ),
      _MenuItem(
        icon: Icons.info_outline_rounded,
        label: 'Learn\nMitti Khata',
        labelHindi: 'जानकारी',
        onTap: () => context.push(MKRoutes.education),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: MKSpacing.sm,
        mainAxisSpacing: MKSpacing.sm,
        childAspectRatio: 1.0,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _MenuTile(item: item, delay: index * 60);
      },
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final String labelHindi;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.labelHindi,
    required this.onTap,
  });
}

class _MenuTile extends StatelessWidget {
  final _MenuItem item;
  final int delay;

  const _MenuTile({required this.item, required this.delay});

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
      color: MKColors.surfaceContainerHigh,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.all(MKSpacing.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, color: MKColors.primary, size: 28),
              const SizedBox(height: MKSpacing.xs),
              Text(
                item.labelHindi,
                style: MKTypography.textTheme.labelSmall?.copyWith(
                  color: MKColors.primary,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                item.label,
                style: MKTypography.textTheme.labelSmall?.copyWith(
                  color: MKColors.onSurfaceVariant,
                  fontSize: 10,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: delay))
        .scale(
          begin: const Offset(0.9, 0.9),
          delay: Duration(milliseconds: delay),
          duration: 300.ms,
          curve: Curves.easeOutBack,
        );
  }
}

// ─────────────────────────────────────────────
// App Info Footer
// ─────────────────────────────────────────────
class _AppInfoFooter extends StatelessWidget {
  const _AppInfoFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        const SizedBox(height: MKSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [MKColors.primary, MKColors.secondary],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.eco_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: MKSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mitti Khata v1.0.0',
                  style: MKTypography.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Government of Madhya Pradesh',
                  style: MKTypography.textTheme.labelSmall?.copyWith(
                    color: MKColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: MKSpacing.sm),
        Text(
          'मध्य प्रदेश सरकार • MeitY • NITI Aayog',
          style: MKTypography.textTheme.labelSmall?.copyWith(
            color: MKColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: MKSpacing.xs),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: MKSpacing.sm),
              ),
              child: Text(
                'Privacy Policy',
                style: MKTypography.textTheme.labelSmall?.copyWith(
                  color: MKColors.primary,
                ),
              ),
            ),
            Text('•',
                style: MKTypography.textTheme.labelSmall?.copyWith(
                  color: MKColors.outline,
                )),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: MKSpacing.sm),
              ),
              child: Text(
                'Terms of Use',
                style: MKTypography.textTheme.labelSmall?.copyWith(
                  color: MKColors.primary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _IdentityHeroHeader extends ConsumerWidget {
  const _IdentityHeroHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(farmerProfileProvider);
    final land = ref.watch(selectedLandProvider);
    final balance = ref.watch(walletBalanceProvider);
    final pensionState = ref.watch(pensionSimProvider);

    final score = land?.prakritiScore ?? profile.praktitiScore;
    final projectedPension = 1000.0 + pensionState.simulatedPensionIncrease;

    return MKCard(
      padding: const EdgeInsets.all(MKSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [MKColors.primary, MKColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    profile.photoInitials,
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: MKSpacing.md),
              // Name and Village
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.fullName,
                      style: MKTypography.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${profile.fullNameHindi} • ${profile.village}',
                      style: MKTypography.textTheme.bodySmall?.copyWith(color: MKColors.outline),
                    ),
                  ],
                ),
              ),
              // Verification status badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: MKColors.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: MKColors.success.withValues(alpha: 0.3)),
                ),
                child: Text(
                  profile.verificationStatus.toUpperCase(),
                  style: const TextStyle(color: MKColors.success, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 0.5),
                ),
              ),
            ],
          ),

          const SizedBox(height: MKSpacing.lg),
          const Divider(height: 1),
          const SizedBox(height: MKSpacing.lg),

          // Overview Stats Grid
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _HeroOverviewItem(
                label: 'Prakriti Score',
                value: '$score',
                icon: Icons.eco_rounded,
                color: Colors.orange,
              ),
              _HeroOverviewItem(
                label: 'Carbon Credits',
                value: '$balance Cr',
                icon: Icons.monetization_on_rounded,
                color: MKColors.creditGold,
              ),
              _HeroOverviewItem(
                label: 'Proj. Pension',
                value: '₹${projectedPension.toStringAsFixed(0)}',
                icon: Icons.savings_rounded,
                color: Colors.blue,
              ),
            ],
          ),

          const SizedBox(height: MKSpacing.lg),

          // Actions
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MKOutlineButton(
                label: 'Identity Card',
                icon: Icons.badge_rounded,
                fullWidth: true,
                onPressed: () {
                  context.push(MKRoutes.farmerIdCard);
                },
              ),
              const SizedBox(height: 8),
              MKPrimaryButton(
                label: 'View Profile',
                icon: Icons.person_rounded,
                fullWidth: true,
                onPressed: () {
                  context.push(MKRoutes.farmerProfile);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroOverviewItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _HeroOverviewItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 9, color: MKColors.outline, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
