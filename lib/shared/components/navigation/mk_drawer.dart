import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart' as legacy_provider;
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/features/auth/auth_controller.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'package:mitti_khata/features/more/wallet_provider.dart';
import 'package:mitti_khata/features/more/pension_provider.dart';
import 'package:mitti_khata/features/more/achievements_provider.dart';

/// Mitti Khata Premium Navigation Sidebar
/// Re-architected following Google/M3 account design systems.
class MKDrawer extends ConsumerWidget {
  const MKDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = legacy_provider.Provider.of<AuthController>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Watch dynamic parameters from Riverpod state
    final lands = ref.watch(filteredLandsProvider);
    final totalArea = lands.fold<double>(0, (sum, l) => sum + l.areaHectares);
    final avgScore = lands.isEmpty
        ? 73
        : (lands.fold<int>(0, (sum, l) => sum + l.prakritiScore) / lands.length).round();

    final credits = ref.watch(walletBalanceProvider);
    final pension = ref.watch(pensionSimProvider);
    final achievements = ref.watch(achievementsProvider);
    final unlockedCount = achievements.where((ach) => ach.isUnlocked).length;

    final initials = auth.userName.isNotEmpty
        ? auth.userName
            .split(' ')
            .take(2)
            .map((w) => w.isNotEmpty ? w[0] : '')
            .join()
            .toUpperCase()
        : 'MK';

    return Drawer(
      backgroundColor: isDark ? const Color(0xFF1E2633) : MKColors.background,
      width: MediaQuery.of(context).size.width * 0.85,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // ── Large Scrollable Menu Options ──
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                physics: const BouncingScrollPhysics(),
                children: [
                  const SizedBox(height: 24),

                  // ── 1. Farmer Profile Header ──
                  _buildProfileHeader(context, auth, initials, avgScore),
                  const SizedBox(height: 32),

                  // ── 2. Services ──
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      'SERVICES',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        color: MKColors.outline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.dashboard_rounded,
                    title: 'Dashboard',
                    route: MKRoutes.home,
                  ),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.landscape_rounded,
                    title: 'Land Passport',
                    route: MKRoutes.lands,
                  ),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.history_rounded,
                    title: 'Environmental Timeline',
                    route: MKRoutes.timeline,
                  ),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.forum_rounded,
                    title: 'Prakriti AI Advisor',
                    route: MKRoutes.aiAdvisor,
                  ),
                  const SizedBox(height: 16),

                  // ── 3. Benefits & Rewards ──
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      'BENEFITS & REWARDS',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        color: MKColors.outline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.account_balance_wallet_rounded,
                    title: 'Carbon Wallet',
                    route: MKRoutes.walletDetails,
                  ),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.account_balance_rounded,
                    title: 'Government Schemes',
                    route: MKRoutes.govSchemes,
                  ),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.calculate_rounded,
                    title: 'Pension Simulator',
                    route: MKRoutes.pensionSimulator,
                  ),
                  const SizedBox(height: 16),

                  // ── 4. App Preferences ──
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      'APP PREFERENCES',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        color: MKColors.outline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.settings_rounded,
                    title: 'Settings',
                    route: MKRoutes.settings,
                  ),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.help_center_rounded,
                    title: 'Help & Support',
                    route: MKRoutes.helpSupport,
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            const Divider(height: 1, color: MKColors.borderGray),

            // ── 4. Bottom Preference Panel ──
            _buildBottomPreferencePanel(context, auth),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Profile Header Card
  // ─────────────────────────────────────────────
  Widget _buildProfileHeader(BuildContext context, AuthController auth, String initials, int avgScore) {
    return Container(
      decoration: BoxDecoration(
        color: MKColors.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white24,
                ),
                child: Center(
                  child: Text(
                    initials,
                    style: const TextStyle(
                      fontFamily: 'Hanken Grotesk',
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            auth.userName.isNotEmpty ? auth.userName : 'Mitti Khata Farmer',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'Hanken Grotesk',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.verified_rounded, color: Colors.blueAccent, size: 20),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Ashta Village, Sehore (MP)',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.8),
                        fontWeight: FontWeight.w500,
                      ),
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



  // ─────────────────────────────────────────────
  // Navigation Menu Cards
  // ─────────────────────────────────────────────
  Widget _buildMenuCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String route,
  }) {
    final currentRoute = GoRouterState.of(context).matchedLocation;
    final isSelected = currentRoute == route;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: isSelected ? MKColors.primary.withValues(alpha: 0.08) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: () {
            Navigator.pop(context);
            context.go(route);
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? MKColors.primary.withValues(alpha: 0.25) : Colors.transparent,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isSelected ? MKColors.primary : MKColors.outline,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected ? MKColors.primary : MKColors.onSurfaceVariant,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: isSelected ? MKColors.primary : MKColors.outline.withValues(alpha: 0.5),
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Preference Panel (Bottom)
  // ─────────────────────────────────────────────
  Widget _buildBottomPreferencePanel(BuildContext context, AuthController auth) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      color: MKColors.backgroundAlt,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Mitti Khata Ecosystem',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Hanken Grotesk',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: MKColors.onSurface,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'v1.0.0 (RC2)',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    color: MKColors.outline,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: MKColors.error.withValues(alpha: 0.1),
              padding: const EdgeInsets.all(12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.power_settings_new_rounded, color: MKColors.error, size: 22),
            onPressed: () async {
              Navigator.pop(context);
              await auth.logout();
              if (context.mounted) context.go(MKRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}
