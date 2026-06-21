import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart' as provider_pkg;
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/shared/components/navigation/mk_app_bar.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import '../auth/auth_controller.dart';
import 'package:mitti_khata/core/models/models.dart';
import '../profile/farmer_profile_provider.dart';

/// Settings Screen — Phase 7 Upgrade
/// Fully reactive via farmerProfileProvider.
/// Adds: AI Personalization, Profile links, Help & Support.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(farmerProfileProvider);
    final notifier = ref.read(farmerProfileProvider.notifier);
    final auth = provider_pkg.Provider.of<AuthController>(context);
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: const MKAppBar(
        title: 'Settings',
        subtitle: 'सेटिंग्स',
        showBackButton: true,
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          MKSpacing.md,
          MKSpacing.md,
          MKSpacing.md,
          MKSpacing.xl + bottomPadding,
        ),
        children: [
          // ── Account / Profile ──
          const _SettingsSectionHeader(
            title: 'Account',
            titleHindi: 'खाता',
            icon: Icons.person_rounded,
          ),
          _ProfileCard(auth: auth, profile: profile)
              .animate()
              .fadeIn(delay: 100.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Language & Display ──
          const _SettingsSectionHeader(
            title: 'Language & Display',
            titleHindi: 'भाषा और प्रदर्शन',
            icon: Icons.translate_rounded,
          ),
          MKCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsListItem(
                  icon: Icons.language_rounded,
                  title: 'Language',
                  titleHindi: 'भाषा',
                  trailing: _LanguageSelector(
                    selectedCode: profile.languageCode,
                    selectedName: profile.languageName,
                    onChanged: (code, name) => notifier.updateLanguage(code, name),
                  ),
                ),
                const Divider(height: 1, indent: 56),
                _SettingsListItem(
                  icon: Icons.text_fields_rounded,
                  title: 'Text Size',
                  titleHindi: 'अक्षर का आकार',
                  trailing: _FontSizeSelector(
                    selected: profile.fontScaleIndex,
                    onChanged: notifier.updateFontScale,
                  ),
                ),
                const Divider(height: 1, indent: 56),
                _SettingsToggle(
                  icon: Icons.dark_mode_rounded,
                  title: 'Dark Mode',
                  titleHindi: 'डार्क मोड',
                  value: profile.isDarkMode,
                  onChanged: notifier.updateDarkMode,
                ),
              ],
            ),
          ).animate().fadeIn(delay: 200.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Notifications ──
          const _SettingsSectionHeader(
            title: 'Notifications',
            titleHindi: 'सूचनाएं',
            icon: Icons.notifications_rounded,
          ),
          MKCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsToggle(
                  icon: Icons.notifications_active_rounded,
                  title: 'All Notifications',
                  titleHindi: 'सभी सूचनाएं',
                  value: profile.notificationsEnabled,
                  onChanged: notifier.updateNotificationsEnabled,
                ),
                const Divider(height: 1, indent: 56),
                _SettingsToggle(
                  icon: Icons.newspaper_rounded,
                  title: 'Weekly Digest',
                  titleHindi: 'साप्ताहिक सारांश',
                  value: profile.weeklyDigest,
                  onChanged: profile.notificationsEnabled
                      ? notifier.updateWeeklyDigest
                      : null,
                ),
                const Divider(height: 1, indent: 56),
                _SettingsToggle(
                  icon: Icons.warning_amber_rounded,
                  title: 'Environmental Alerts',
                  titleHindi: 'पर्यावरण अलर्ट',
                  value: profile.environmentalAlerts,
                  onChanged: profile.notificationsEnabled
                      ? notifier.updateEnvironmentalAlerts
                      : null,
                ),
                const Divider(height: 1, indent: 56),
                _SettingsToggle(
                  icon: Icons.account_balance_rounded,
                  title: 'Scheme Alerts',
                  titleHindi: 'योजना अलर्ट',
                  value: profile.schemeAlerts,
                  onChanged: profile.notificationsEnabled
                      ? notifier.updateSchemeAlerts
                      : null,
                ),
              ],
            ),
          ).animate().fadeIn(delay: 300.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── AI Personalization ──
          const _SettingsSectionHeader(
            title: 'AI Personalization',
            titleHindi: 'AI व्यक्तिगतकरण',
            icon: Icons.auto_awesome_rounded,
          ),
          MKCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsListItem(
                  icon: Icons.translate_rounded,
                  title: 'AI Response Language',
                  titleHindi: 'AI उत्तर भाषा',
                  trailing: _AiLanguageSelector(
                    selected: profile.aiLanguage,
                    onChanged: notifier.updateAiLanguage,
                  ),
                ),
                const Divider(height: 1, indent: 56),
                _SettingsToggle(
                  icon: Icons.record_voice_over_rounded,
                  title: 'Voice Assistant',
                  titleHindi: 'वॉइस असिस्टेंट',
                  value: profile.aiVoiceEnabled,
                  onChanged: notifier.updateAiVoice,
                ),
                const Divider(height: 1, indent: 56),
                _SettingsListItem(
                  icon: Icons.tune_rounded,
                  title: 'Response Depth',
                  titleHindi: 'उत्तर गहराई',
                  trailing: _ContextDepthSelector(
                    selected: profile.aiContextDepth,
                    onChanged: notifier.updateAiContextDepth,
                  ),
                ),
                const Divider(height: 1, indent: 56),
                _SettingsToggle(
                  icon: Icons.person_search_rounded,
                  title: 'Use Personal Farm Data',
                  titleHindi: 'व्यक्तिगत डेटा उपयोग',
                  subtitle: 'Allow AI to reference your land and soil data',
                  value: profile.aiUsePersonalData,
                  onChanged: notifier.updateAiUsePersonalData,
                ),
              ],
            ),
          ).animate().fadeIn(delay: 350.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Privacy & Data ──
          const _SettingsSectionHeader(
            title: 'Privacy & Data',
            titleHindi: 'गोपनीयता और डेटा',
            icon: Icons.shield_rounded,
          ),
          MKCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsToggle(
                  icon: Icons.share_rounded,
                  title: 'Share with Government',
                  titleHindi: 'सरकार से साझा करें',
                  subtitle: 'Allow Mitti Khata to share your land data with government agencies',
                  value: profile.dataSharedWithGovt,
                  onChanged: notifier.updateDataSharing,
                ),
                const Divider(height: 1, indent: 56),
                _SettingsNavItem(
                  icon: Icons.download_rounded,
                  title: 'Download My Data',
                  titleHindi: 'डेटा डाउनलोड करें',
                  onTap: () => _showDownloadDialog(context),
                ),
                const Divider(height: 1, indent: 56),
                _SettingsNavItem(
                  icon: Icons.policy_rounded,
                  title: 'Privacy Policy',
                  titleHindi: 'गोपनीयता नीति',
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Privacy policy will be available at mp.gov.in/mittkhata'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 400.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Sync & Storage ──
          const _SettingsSectionHeader(
            title: 'Sync & Offline',
            titleHindi: 'सिंक और ऑफ़लाइन',
            icon: Icons.sync_rounded,
          ),
          MKCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsToggle(
                  icon: Icons.sync_rounded,
                  title: 'Auto Sync',
                  titleHindi: 'स्वचालित सिंक',
                  subtitle: 'Automatically sync when connected',
                  value: profile.autoSync,
                  onChanged: notifier.updateAutoSync,
                ),
                const Divider(height: 1, indent: 56),
                _SettingsNavItem(
                  icon: Icons.cloud_sync_rounded,
                  title: 'Sync Now',
                  titleHindi: 'अभी सिंक करें',
                  subtitle: 'Manually trigger data sync',
                  onTap: () => _syncNow(context),
                ),
                const Divider(height: 1, indent: 56),
                _SettingsNavItem(
                  icon: Icons.storage_rounded,
                  title: 'Offline Storage',
                  titleHindi: 'ऑफ़लाइन स्टोरेज',
                  subtitle: '150 MB used • 30 days cached',
                  onTap: () {},
                ),
              ],
            ),
          ).animate().fadeIn(delay: 500.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Help & Support ──
          const _SettingsSectionHeader(
            title: 'Help & Support',
            titleHindi: 'मदद और समर्थन',
            icon: Icons.help_rounded,
          ),
          MKCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsNavItem(
                  icon: Icons.help_center_rounded,
                  title: 'Help Center',
                  titleHindi: 'सहायता केंद्र',
                  subtitle: 'FAQ, tutorials, and support',
                  onTap: () => context.push(MKRoutes.helpSupport),
                ),
                const Divider(height: 1, indent: 56),
                _SettingsNavItem(
                  icon: Icons.phone_in_talk_rounded,
                  title: 'Call Helpline',
                  titleHindi: '1800-180-1234 (Toll Free)',
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Calling 1800-180-1234...'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  ),
                ),
                const Divider(height: 1, indent: 56),
                _SettingsNavItem(
                  icon: Icons.info_rounded,
                  title: 'About Mitti Khata',
                  titleHindi: 'मिट्टी खाता के बारे में',
                  subtitle: 'Version 1.0.0 • Government of MP',
                  onTap: () => _showAboutDialog(context),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 600.ms),

          const SizedBox(height: MKSpacing.xl),

          // ── Danger Zone ──
          MKCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsNavItem(
                  icon: Icons.logout_rounded,
                  title: 'Logout',
                  titleHindi: 'लॉग आउट',
                  iconColor: MKColors.error,
                  titleColor: MKColors.error,
                  onTap: () => _showLogoutDialog(context, auth),
                ),
                const Divider(height: 1, indent: 56),
                _SettingsNavItem(
                  icon: Icons.delete_forever_rounded,
                  title: 'Delete Account',
                  titleHindi: 'खाता हटाएं',
                  subtitle: 'Permanently delete all your data',
                  iconColor: MKColors.error,
                  titleColor: MKColors.error,
                  onTap: () => _showDeleteDialog(context),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 700.ms),
        ],
      ),
    );
  }

  void _syncNow(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Sync complete'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthController auth) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout from Mitti Khata?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(context);
              await auth.logout();
              if (context.mounted) context.go(MKRoutes.login);
            },
            style: FilledButton.styleFrom(backgroundColor: MKColors.error),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'This will permanently delete all your data including '
          'land records, credits, and pension history. '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            style: FilledButton.styleFrom(backgroundColor: MKColors.error),
            child: const Text('I understand, Delete'),
          ),
        ],
      ),
    );
  }

  void _showDownloadDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Download Your Data'),
        content: const Text(
          'We will prepare a complete export of your data '
          'including land records, timeline, credits, and pension history.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Data export coming soon'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Request Export'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Mitti Khata',
      applicationVersion: '1.0.0',
      applicationLegalese:
          '© 2025 Government of Madhya Pradesh\nAll rights reserved.\n\n'
          'An initiative by Government of MP, MeitY & NITI Aayog.',
    );
  }
}

// ─────────────────────────────────────────────
// Profile Card
// ─────────────────────────────────────────────

class _ProfileCard extends StatelessWidget {
  final AuthController auth;
  final FarmerProfile profile;

  const _ProfileCard({required this.auth, required this.profile});

  @override
  Widget build(BuildContext context) {
    return MKCard(
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: MKSpacing.avatarLg,
                height: MKSpacing.avatarLg,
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
                    style: MKTypography.textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: MKSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.fullName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: MKTypography.textTheme.titleMedium,
                    ),
                    Text(
                      profile.fullNameHindi,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: MKTypography.textTheme.bodySmall?.copyWith(
                        color: MKColors.primary,
                      ),
                    ),
                    Text(
                      'ID: ${profile.praktitiId}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: MKTypography.textTheme.labelSmall?.copyWith(
                        color: MKColors.outline,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: MKSpacing.md),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => context.push(MKRoutes.farmerProfile),
                  icon: const Icon(Icons.person_rounded, size: 16),
                  label: const Text('View Profile'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(MKSpacing.minTouchTarget),
                  ),
                ),
              ),
              const SizedBox(width: MKSpacing.sm),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => context.push(MKRoutes.farmerIdCard),
                  icon: const Icon(Icons.credit_card_rounded, size: 16),
                  label: const Text('ID Card'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(MKSpacing.minTouchTarget),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Section Header
// ─────────────────────────────────────────────
class _SettingsSectionHeader extends StatelessWidget {
  final String title;
  final String titleHindi;
  final IconData icon;

  const _SettingsSectionHeader({
    required this.title,
    required this.titleHindi,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: MKSpacing.sm, left: MKSpacing.xs),
      child: Row(
        children: [
          Icon(icon, size: 16, color: MKColors.primary),
          const SizedBox(width: MKSpacing.xs),
          Expanded(
            child: Text(
              '$titleHindi • $title',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: MKTypography.sectionLabel.copyWith(color: MKColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Settings Widgets
// ─────────────────────────────────────────────

class _SettingsToggle extends StatelessWidget {
  final IconData icon;
  final String title;
  final String titleHindi;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  const _SettingsToggle({
    required this.icon,
    required this.title,
    required this.titleHindi,
    this.subtitle,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: MKColors.onSurfaceVariant, size: MKSpacing.iconMd),
      title: Text(title, style: MKTypography.textTheme.titleSmall),
      subtitle: subtitle != null
          ? Text(subtitle!, style: MKTypography.textTheme.bodySmall)
          : Text(
              titleHindi,
              style: MKTypography.textTheme.bodySmall?.copyWith(
                color: MKColors.primary.withValues(alpha: 0.7),
              ),
            ),
      trailing: Switch(value: value, onChanged: onChanged),
      onTap: onChanged != null ? () => onChanged!(!value) : null,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: MKSpacing.md,
        vertical: MKSpacing.xs,
      ),
    );
  }
}

class _SettingsNavItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String titleHindi;
  final String? subtitle;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? titleColor;

  const _SettingsNavItem({
    required this.icon,
    required this.title,
    required this.titleHindi,
    this.subtitle,
    required this.onTap,
    this.iconColor,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: iconColor ?? MKColors.onSurfaceVariant, size: MKSpacing.iconMd),
      title: Text(
        title,
        style: MKTypography.textTheme.titleSmall?.copyWith(color: titleColor),
      ),
      subtitle: subtitle != null
          ? Text(subtitle!, style: MKTypography.textTheme.bodySmall)
          : Text(
              titleHindi,
              style: MKTypography.textTheme.bodySmall?.copyWith(
                color: MKColors.primary.withValues(alpha: 0.7),
              ),
            ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 14,
        color: MKColors.onSurfaceVariant,
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: MKSpacing.md,
        vertical: MKSpacing.xs,
      ),
    );
  }
}

class _SettingsListItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String titleHindi;
  final Widget trailing;

  const _SettingsListItem({
    required this.icon,
    required this.title,
    required this.titleHindi,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: MKSpacing.md,
        vertical: MKSpacing.sm,
      ),
      child: Row(
        children: [
          Icon(icon, color: MKColors.onSurfaceVariant, size: MKSpacing.iconMd),
          const SizedBox(width: MKSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: MKTypography.textTheme.titleSmall),
                Text(
                  titleHindi,
                  style: MKTypography.textTheme.bodySmall?.copyWith(
                    color: MKColors.primary.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Language Selector
// ─────────────────────────────────────────────

class _LanguageSelector extends StatelessWidget {
  final String selectedCode;
  final String selectedName;
  final void Function(String code, String name) onChanged;

  static const List<Map<String, String>> _langs = [
    {'code': 'hi', 'name': 'हिंदी'},
    {'code': 'en', 'name': 'English'},
    {'code': 'mr', 'name': 'मराठी'},
    {'code': 'bn', 'name': 'বাংলা'},
  ];

  const _LanguageSelector({
    required this.selectedCode,
    required this.selectedName,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showPicker(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: MKSpacing.sm, vertical: MKSpacing.xs),
        decoration: BoxDecoration(
          color: MKColors.primaryContainer,
          borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              selectedName,
              style: MKTypography.textTheme.labelMedium?.copyWith(
                color: MKColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.arrow_drop_down_rounded, size: 18, color: MKColors.primary),
          ],
        ),
      ),
    );
  }

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: _langs.map((lang) {
          final isSelected = lang['code'] == selectedCode;
          return ListTile(
            title: Text(lang['name']!),
            selected: isSelected,
            selectedColor: MKColors.primary,
            trailing: isSelected
                ? const Icon(Icons.check_rounded, color: MKColors.primary)
                : null,
            onTap: () {
              onChanged(lang['code']!, lang['name']!);
              Navigator.pop(context);
            },
          );
        }).toList(),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Font Size Selector
// ─────────────────────────────────────────────

class _FontSizeSelector extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;

  static const List<String> _sizes = ['Small', 'Normal', 'Large'];

  const _FontSizeSelector({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: _sizes.asMap().entries.map((e) {
        final isSelected = e.key == selected;
        return GestureDetector(
          onTap: () => onChanged(e.key),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(left: 4),
            padding: const EdgeInsets.symmetric(horizontal: MKSpacing.sm, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected ? MKColors.primaryContainer : MKColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
            ),
            child: Text(
              e.value,
              style: TextStyle(
                fontSize: 10.0 + e.key * 2,
                color: isSelected ? MKColors.primary : MKColors.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ─────────────────────────────────────────────
// AI Language Selector
// ─────────────────────────────────────────────

class _AiLanguageSelector extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  static const List<Map<String, String>> _options = [
    {'value': 'mixed', 'label': 'Hindi + English'},
    {'value': 'hi', 'label': 'हिंदी'},
    {'value': 'en', 'label': 'English'},
  ];

  const _AiLanguageSelector({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final current = _options.firstWhere(
      (o) => o['value'] == selected,
      orElse: () => _options.first,
    );
    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context,
        builder: (_) => Column(
          mainAxisSize: MainAxisSize.min,
          children: _options.map((opt) {
            final isSelected = opt['value'] == selected;
            return ListTile(
              title: Text(opt['label']!),
              selected: isSelected,
              selectedColor: MKColors.primary,
              trailing: isSelected ? const Icon(Icons.check_rounded, color: MKColors.primary) : null,
              onTap: () {
                onChanged(opt['value']!);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: MKSpacing.sm, vertical: MKSpacing.xs),
        decoration: BoxDecoration(
          color: MKColors.secondaryContainer,
          borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              current['label']!,
              style: MKTypography.textTheme.labelMedium?.copyWith(
                color: MKColors.onSecondaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.arrow_drop_down_rounded, size: 18, color: MKColors.onSecondaryContainer),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// AI Context Depth Selector
// ─────────────────────────────────────────────

class _ContextDepthSelector extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  static const List<Map<String, String>> _depths = [
    {'value': 'simple', 'label': 'Simple'},
    {'value': 'standard', 'label': 'Standard'},
    {'value': 'detailed', 'label': 'Detailed'},
  ];

  const _ContextDepthSelector({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: _depths.map((d) {
        final isSelected = d['value'] == selected;
        return GestureDetector(
          onTap: () => onChanged(d['value']!),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(left: 4),
            padding: const EdgeInsets.symmetric(horizontal: MKSpacing.sm, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected ? MKColors.secondaryContainer : MKColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
            ),
            child: Text(
              d['label']!,
              style: TextStyle(
                fontSize: 10,
                color: isSelected ? MKColors.onSecondaryContainer : MKColors.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
