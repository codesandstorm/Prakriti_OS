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
import 'package:mitti_khata/core/models/models.dart';
import 'farmer_profile_provider.dart';

/// Farmer Profile Screen
/// Full editable profile with personal details, land summary, and security.
class FarmerProfileScreen extends ConsumerStatefulWidget {
  const FarmerProfileScreen({super.key});

  @override
  ConsumerState<FarmerProfileScreen> createState() => _FarmerProfileScreenState();
}

class _FarmerProfileScreenState extends ConsumerState<FarmerProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(farmerProfileProvider);
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: MKAppBar(
        title: 'My Profile',
        subtitle: 'मेरी प्रोफ़ाइल',
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_2_rounded),
            onPressed: () => context.push(MKRoutes.farmerIdCard),
            tooltip: 'View Identity Card',
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          MKSpacing.md,
          MKSpacing.md,
          MKSpacing.md,
          MKSpacing.xl + bottomPadding,
        ),
        children: [
          // ── Header / Avatar ──
          _buildProfileHeader(context, profile).animate().fadeIn(duration: 400.ms),

          const SizedBox(height: MKSpacing.xl),

          // ── Identity Card CTA ──
          _buildIdCardCta(context).animate().fadeIn(delay: 100.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Personal Details ──
          _buildSectionHeader('Personal Details', 'व्यक्तिगत जानकारी', Icons.person_rounded),
          _buildPersonalDetails(context, profile).animate().fadeIn(delay: 200.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Land Summary ──
          _buildSectionHeader('Land Summary', 'भूमि सारांश', Icons.terrain_rounded),
          _buildLandSummary(context).animate().fadeIn(delay: 300.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Security & Linking ──
          _buildSectionHeader('Identity & Security', 'पहचान और सुरक्षा', Icons.security_rounded),
          _buildSecuritySection(context, profile).animate().fadeIn(delay: 400.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Verification Status ──
          _buildVerificationBanner(profile).animate().fadeIn(delay: 500.ms),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, FarmerProfile profile) {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [MKColors.primary, MKColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: MKColors.primary.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    profile.photoInitials,
                    style: MKTypography.textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Camera access will be enabled in production.'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  ),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: MKColors.secondary,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 16),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: MKSpacing.md),
          Text(
            profile.fullName,
            style: MKTypography.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            profile.fullNameHindi,
            style: MKTypography.textTheme.bodyMedium?.copyWith(
              color: MKColors.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: MKSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: MKSpacing.md, vertical: 4),
            decoration: BoxDecoration(
              color: profile.verificationStatus == 'Verified'
                  ? MKColors.success.withValues(alpha: 0.12)
                  : MKColors.warning.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
              border: Border.all(
                color: profile.verificationStatus == 'Verified'
                    ? MKColors.success
                    : MKColors.warning,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  profile.verificationStatus == 'Verified'
                      ? Icons.verified_rounded
                      : Icons.pending_rounded,
                  size: 14,
                  color: profile.verificationStatus == 'Verified'
                      ? MKColors.success
                      : MKColors.warning,
                ),
                const SizedBox(width: 4),
                Text(
                  '${profile.verificationStatus} Farmer',
                  style: MKTypography.textTheme.labelMedium?.copyWith(
                    color: profile.verificationStatus == 'Verified'
                        ? MKColors.success
                        : MKColors.warning,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: MKSpacing.sm),
          Text(
            'ID: ${profile.praktitiId}',
            style: MKTypography.textTheme.labelSmall?.copyWith(
              color: MKColors.outline,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdCardCta(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(MKRoutes.farmerIdCard),
      child: Container(
        padding: const EdgeInsets.all(MKSpacing.md),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)],
          ),
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
              ),
              child: const Icon(Icons.credit_card_rounded, color: Colors.white, size: 26),
            ),
            const SizedBox(width: MKSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'View Digital Identity Card',
                    style: MKTypography.textTheme.titleSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'डिजिटल पहचान पत्र देखें • QR Code, Badges',
                    style: MKTypography.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white54, size: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String hindi, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: MKSpacing.sm, left: MKSpacing.xs),
      child: Row(
        children: [
          Icon(icon, size: 16, color: MKColors.primary),
          const SizedBox(width: MKSpacing.xs),
          Text(
            '$hindi • $title',
            style: MKTypography.sectionLabel.copyWith(color: MKColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalDetails(BuildContext context, FarmerProfile profile) {
    return MKCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _ProfileDetailTile(
            icon: Icons.person_rounded,
            label: 'Full Name',
            labelHindi: 'पूरा नाम',
            value: profile.fullName,
            valueHindi: profile.fullNameHindi,
            onEdit: () => _showEditDialog(
              context,
              'Edit Name',
              profile.fullName,
              (val) => ref.read(farmerProfileProvider.notifier).updatePersonalDetails(fullName: val),
            ),
          ),
          const Divider(height: 1, indent: 56),
          _ProfileDetailTile(
            icon: Icons.phone_rounded,
            label: 'Mobile Number',
            labelHindi: 'मोबाइल नंबर',
            value: profile.mobileNumber,
            onEdit: () => _showEditDialog(
              context,
              'Edit Mobile',
              profile.mobileNumber,
              (val) => ref.read(farmerProfileProvider.notifier).updatePersonalDetails(mobileNumber: val),
            ),
          ),
          const Divider(height: 1, indent: 56),
          _ProfileDetailTile(
            icon: Icons.home_rounded,
            label: 'Village',
            labelHindi: 'गाँव',
            value: profile.village,
            onEdit: () => _showEditDialog(
              context,
              'Edit Village',
              profile.village,
              (val) => ref.read(farmerProfileProvider.notifier).updatePersonalDetails(village: val),
            ),
          ),
          const Divider(height: 1, indent: 56),
          _ProfileDetailTile(
            icon: Icons.location_city_rounded,
            label: 'Block',
            labelHindi: 'ब्लॉक',
            value: profile.block,
            onEdit: () => _showEditDialog(
              context,
              'Edit Block',
              profile.block,
              (val) => ref.read(farmerProfileProvider.notifier).updatePersonalDetails(block: val),
            ),
          ),
          const Divider(height: 1, indent: 56),
          _ProfileDetailTile(
            icon: Icons.map_rounded,
            label: 'District',
            labelHindi: 'जिला',
            value: '${profile.district}, ${profile.state}',
            onEdit: () {},
            isReadOnly: true,
          ),
          const Divider(height: 1, indent: 56),
          _ProfileDetailTile(
            icon: Icons.work_rounded,
            label: 'Occupation',
            labelHindi: 'पेशा',
            value: profile.occupation,
            onEdit: () {},
            isReadOnly: true,
          ),
        ],
      ),
    );
  }

  Widget _buildLandSummary(BuildContext context) {
    return MKCard(
      child: Column(
        children: [
          const Row(
            children: [
              _LandStat(icon: Icons.terrain_rounded, label: 'Total Plots', value: '2', color: MKColors.primary),
              _LandStat(icon: Icons.straighten_rounded, label: 'Total Area', value: '1.5 Ha', color: MKColors.secondary),
              _LandStat(icon: Icons.speed_rounded, label: 'Avg Score', value: '73', color: MKColors.govGreen),
              _LandStat(icon: Icons.account_balance_rounded, label: 'Schemes', value: '3', color: MKColors.tertiary),
            ],
          ),
          const SizedBox(height: MKSpacing.md),
          MKOutlineButton(
            label: 'View Land Passport',
            onPressed: () => context.go(MKRoutes.lands),
            icon: Icons.open_in_new_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildSecuritySection(BuildContext context, FarmerProfile profile) {
    return MKCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _SecurityTile(
            icon: Icons.fingerprint_rounded,
            label: 'Aadhaar Link',
            labelHindi: 'आधार लिंक',
            isLinked: profile.aadhaarLinked,
            linkedText: 'Linked ****${profile.aadhaarLastFour}',
            unlinkedText: 'Link Aadhaar',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Aadhaar linking via OTP will be enabled in production.'),
                behavior: SnackBarBehavior.floating,
              ),
            ),
          ),
          const Divider(height: 1, indent: 56),
          _SecurityTile(
            icon: Icons.family_restroom_rounded,
            label: 'mParivaar',
            labelHindi: 'एम परिवार',
            isLinked: profile.mParivaarLinked,
            linkedText: 'Linked',
            unlinkedText: 'Link mParivaar',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('mParivaar integration is active.'),
                behavior: SnackBarBehavior.floating,
              ),
            ),
          ),
          const Divider(height: 1, indent: 56),
          _SecurityTile(
            icon: Icons.lock_rounded,
            label: 'DigiLocker',
            labelHindi: 'डिजीलॉकर',
            isLinked: profile.digiLockerLinked,
            linkedText: 'Documents Synced',
            unlinkedText: 'Connect DigiLocker',
            onTap: () {
              ref.read(farmerProfileProvider.notifier).toggleDigiLocker();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    profile.digiLockerLinked
                        ? 'DigiLocker disconnected.'
                        : 'DigiLocker connection will be available in production.',
                  ),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVerificationBanner(FarmerProfile profile) {
    return Container(
      padding: const EdgeInsets.all(MKSpacing.md),
      decoration: BoxDecoration(
        color: MKColors.primaryContainer,
        borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
      ),
      child: Row(
        children: [
          Icon(Icons.info_rounded, color: MKColors.primary, size: 20),
          const SizedBox(width: MKSpacing.sm),
          Expanded(
            child: Text(
              'Your profile is verified by the Block Agriculture Officer. '
              'आपकी प्रोफ़ाइल ब्लॉक कृषि अधिकारी द्वारा सत्यापित है।',
              style: MKTypography.textTheme.bodySmall?.copyWith(
                color: MKColors.onPrimaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(
    BuildContext context,
    String title,
    String currentValue,
    Function(String) onSave,
  ) {
    final controller = TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              onSave(controller.text.trim());
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Profile Detail Tile
// ─────────────────────────────────────────────

class _ProfileDetailTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String labelHindi;
  final String value;
  final String? valueHindi;
  final VoidCallback onEdit;
  final bool isReadOnly;

  const _ProfileDetailTile({
    required this.icon,
    required this.label,
    required this.labelHindi,
    required this.value,
    this.valueHindi,
    required this.onEdit,
    this.isReadOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: MKColors.onSurfaceVariant, size: MKSpacing.iconMd),
      title: Text(value, style: MKTypography.textTheme.titleSmall),
      subtitle: valueHindi != null
          ? Text(
              '$labelHindi • $valueHindi',
              style: MKTypography.textTheme.bodySmall?.copyWith(
                color: MKColors.primary.withValues(alpha: 0.7),
              ),
            )
          : Text(labelHindi, style: MKTypography.textTheme.bodySmall),
      trailing: isReadOnly
          ? const Icon(Icons.lock_outline_rounded, size: 16, color: MKColors.outline)
          : IconButton(
              icon: const Icon(Icons.edit_rounded, size: 18),
              color: MKColors.primary,
              onPressed: onEdit,
            ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: MKSpacing.md,
        vertical: MKSpacing.xs,
      ),
      minLeadingWidth: 24,
    );
  }
}

// ─────────────────────────────────────────────
// Land Stat Tile
// ─────────────────────────────────────────────

class _LandStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _LandStat({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 4),
          Text(
            value,
            style: MKTypography.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          Text(
            label,
            style: MKTypography.textTheme.labelSmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Security Tile
// ─────────────────────────────────────────────

class _SecurityTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String labelHindi;
  final bool isLinked;
  final String linkedText;
  final String unlinkedText;
  final VoidCallback onTap;

  const _SecurityTile({
    required this.icon,
    required this.label,
    required this.labelHindi,
    required this.isLinked,
    required this.linkedText,
    required this.unlinkedText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: MKColors.onSurfaceVariant, size: MKSpacing.iconMd),
      title: Text(label, style: MKTypography.textTheme.titleSmall),
      subtitle: Text(
        '$labelHindi • ${isLinked ? linkedText : unlinkedText}',
        style: MKTypography.textTheme.bodySmall?.copyWith(
          color: isLinked ? MKColors.success : MKColors.warning,
        ),
      ),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: MKSpacing.sm, vertical: 4),
        decoration: BoxDecoration(
          color: (isLinked ? MKColors.success : MKColors.warning).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
        ),
        child: Text(
          isLinked ? 'Linked' : 'Link',
          style: MKTypography.textTheme.labelSmall?.copyWith(
            color: isLinked ? MKColors.success : MKColors.warning,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: MKSpacing.md,
        vertical: MKSpacing.xs,
      ),
    );
  }
}
