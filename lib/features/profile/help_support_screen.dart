import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/core/constants/app_constants.dart';
import 'package:mitti_khata/core/services/connectivity_service.dart';
import 'package:mitti_khata/shared/components/navigation/mk_app_bar.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';

/// Help & Support Center
/// FAQ, helpline, system info, and issue reporting.
class HelpSupportScreen extends ConsumerStatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  ConsumerState<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends ConsumerState<HelpSupportScreen> {
  @override
  Widget build(BuildContext context) {
    final connectivity = ref.watch(connectivityProvider);
    final isOnline = connectivity == MKConnectivityState.connected;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: const MKAppBar(
        title: 'Help & Support',
        subtitle: 'मदद और समर्थन',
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
          // ── Quick Actions ──
          _buildSectionHeader('Quick Help', 'त्वरित सहायता', Icons.flash_on_rounded),
          _buildQuickHelpGrid(context).animate().fadeIn(delay: 100.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── FAQ ──
          _buildSectionHeader('Frequently Asked Questions', 'अक्सर पूछे जाने वाले प्रश्न', Icons.quiz_rounded),
          _buildFaqSection().animate().fadeIn(delay: 200.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Video Tutorials ──
          _buildSectionHeader('Video Tutorials', 'वीडियो ट्यूटोरियल', Icons.play_circle_rounded),
          _buildTutorialsSection(context).animate().fadeIn(delay: 300.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── System Info ──
          _buildSectionHeader('System Information', 'सिस्टम जानकारी', Icons.info_rounded),
          _buildSystemInfo(isOnline).animate().fadeIn(delay: 400.ms),

          const SizedBox(height: MKSpacing.lg),

          // ── Report Issue ──
          _buildSectionHeader('Report Issue', 'समस्या रिपोर्ट करें', Icons.bug_report_rounded),
          _buildReportIssue(context).animate().fadeIn(delay: 500.ms),
        ],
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

  Widget _buildQuickHelpGrid(BuildContext context) {
    final items = [
      _HelpAction(
        icon: Icons.phone_in_talk_rounded,
        label: 'Call Helpline',
        labelHindi: '1800-180-1234',
        color: MKColors.success,
        onTap: () => _showAction(context, 'Calling helpline 1800-180-1234 (Toll Free)'),
      ),
      _HelpAction(
        icon: Icons.chat_rounded,
        label: 'WhatsApp',
        labelHindi: 'व्हाट्सएप',
        color: const Color(0xFF25D366),
        onTap: () => _showAction(context, 'WhatsApp support will open in production.'),
      ),
      _HelpAction(
        icon: Icons.email_rounded,
        label: 'Email Us',
        labelHindi: 'ईमेल',
        color: MKColors.tertiary,
        onTap: () => _showAction(context, 'Email: support@mittkhata.mp.gov.in'),
      ),
      _HelpAction(
        icon: Icons.support_agent_rounded,
        label: 'Raise Ticket',
        labelHindi: 'टिकट बनाएं',
        color: MKColors.warning,
        onTap: () => _showRaiseTicketDialog(context),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: MKSpacing.sm,
        mainAxisSpacing: MKSpacing.sm,
        childAspectRatio: 2.2,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final item = items[i];
        return GestureDetector(
          onTap: item.onTap,
          child: Container(
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
              border: Border.all(color: item.color.withValues(alpha: 0.2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: item.color, size: 24),
                const SizedBox(width: MKSpacing.sm),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.label,
                      style: MKTypography.textTheme.labelMedium?.copyWith(
                        color: item.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      item.labelHindi,
                      style: MKTypography.textTheme.labelSmall?.copyWith(
                        color: item.color.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFaqSection() {
    final faqs = [
      _Faq(
        q: 'What is Prakriti Score? (प्रकृति स्कोर क्या है?)',
        a: 'Prakriti Score is a 0–100 index measuring the environmental health of your farmland. '
            'It considers soil health, water usage, tree cover, and sustainable practices. '
            'Higher score = more benefits and credits.\n\n'
            'प्रकृति स्कोर 0-100 का एक सूचकांक है जो आपकी कृषि भूमि के पर्यावरणीय स्वास्थ्य को मापता है।',
      ),
      _Faq(
        q: 'How do I earn Mitti Credits? (मिट्टी क्रेडिट कैसे कमाएं?)',
        a: 'Credits are earned by: planting trees (+4 per tree), zero crop burning (+50/month), '
            'completing soil tests (+100), building ponds (+80), and consistent use of sustainable practices.\n\n'
            'पेड़ लगाने, फसल न जलाने, मिट्टी परीक्षण, तालाब निर्माण से क्रेडिट मिलते हैं।',
      ),
      _Faq(
        q: 'How do I link my Aadhaar? (आधार लिंक कैसे करें?)',
        a: 'Go to My Profile → Identity & Security → Aadhaar Link. '
            'You will receive a one-time OTP on your Aadhaar-linked mobile number.\n\n'
            'मेरी प्रोफाइल → पहचान और सुरक्षा → आधार लिंक पर जाएं।',
      ),
      _Faq(
        q: 'What happens when I am offline? (ऑफलाइन होने पर क्या होता है?)',
        a: 'Mitti Khata works offline. Your data is cached for 30 days. When you reconnect, '
            'all changes sync automatically.\n\n'
            'मिट्टी खाता ऑफलाइन काम करता है। 30 दिनों तक डेटा कैश रहता है।',
      ),
      _Faq(
        q: 'How do I apply for government schemes? (सरकारी योजनाओं के लिए कैसे आवेदन करें?)',
        a: 'Go to More → Government Schemes. View eligible schemes and tap "Apply". '
            'Your data is pre-filled from your profile.\n\n'
            'अधिक → सरकारी योजनाएं पर जाएं। पात्र योजनाएं देखें और "आवेदन करें" पर टैप करें।',
      ),
      _Faq(
        q: 'How does the AI advisor work? (AI सलाहकार कैसे काम करता है?)',
        a: 'Prakriti AI is powered by Gemini. It uses your land data, soil health, weather, '
            'and farming context to give personalized advice in Hindi and English.\n\n'
            'प्रकृति AI, Gemini द्वारा संचालित है। यह आपकी भूमि, मिट्टी और मौसम डेटा का उपयोग करता है।',
      ),
      _Faq(
        q: 'Is my data safe? (मेरा डेटा सुरक्षित है?)',
        a: 'Yes. Your data is stored locally on your device and encrypted. '
            'Government data sharing can be disabled in Settings → Privacy.\n\n'
            'हां। आपका डेटा आपके डिवाइस पर स्थानीय रूप से संग्रहीत और एन्क्रिप्ट है।',
      ),
      _Faq(
        q: 'How do I update my land information? (भूमि जानकारी कैसे अपडेट करें?)',
        a: 'Go to Land Passport → your land → tap any soil parameter to update. '
            'You can also scan a Soil Health Card using the Document Scanner.\n\n'
            'भूमि पासपोर्ट → अपनी भूमि → किसी भी मृदा पैरामीटर पर टैप करें।',
      ),
    ];

    return MKCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: faqs.asMap().entries.map((e) {
          return Theme(
            data: ThemeData().copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              leading: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: MKColors.primaryContainer,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text(
                    '${e.key + 1}',
                    style: TextStyle(
                      color: MKColors.primary,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              title: Text(
                e.value.q,
                style: MKTypography.textTheme.titleSmall,
              ),
              childrenPadding: const EdgeInsets.fromLTRB(
                MKSpacing.lg, 0, MKSpacing.md, MKSpacing.md,
              ),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  e.value.a,
                  style: MKTypography.textTheme.bodyMedium?.copyWith(
                    color: MKColors.onSurfaceVariant,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTutorialsSection(BuildContext context) {
    final tutorials = [
      _Tutorial(title: 'Getting Started', hindi: 'शुरुआत कैसे करें', duration: '2:30'),
      _Tutorial(title: 'Upload Soil Health Card', hindi: 'मृदा स्वास्थ्य कार्ड', duration: '3:15'),
      _Tutorial(title: 'Earn Mitti Credits', hindi: 'क्रेडिट कैसे कमाएं', duration: '4:00'),
      _Tutorial(title: 'Apply for Schemes', hindi: 'योजना के लिए आवेदन', duration: '2:45'),
    ];

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: tutorials.length,
        separatorBuilder: (_, __) => const SizedBox(width: MKSpacing.sm),
        itemBuilder: (_, i) {
          final t = tutorials[i];
          return GestureDetector(
            onTap: () => _showAction(context, 'Video "${t.title}" will open in the Tutorial Library.'),
            child: Container(
              width: 160,
              padding: const EdgeInsets.all(MKSpacing.sm),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    MKColors.primary.withValues(alpha: 0.1),
                    MKColors.secondary.withValues(alpha: 0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                border: Border.all(color: MKColors.primary.withValues(alpha: 0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.play_circle_filled_rounded, color: MKColors.primary, size: 28),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: MKColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          t.duration,
                          style: TextStyle(
                            fontSize: 10,
                            color: MKColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.title,
                        style: MKTypography.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        t.hindi,
                        style: MKTypography.textTheme.labelSmall?.copyWith(
                          color: MKColors.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSystemInfo(bool isOnline) {
    return MKCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _SysInfoTile(label: 'App Version', value: MKConstants.appVersion),
          const Divider(height: 1, indent: 16),
          _SysInfoTile(label: 'Organization', value: MKConstants.orgMP),
          const Divider(height: 1, indent: 16),
          _SysInfoTile(label: 'Network Status', value: isOnline ? 'Online ✓' : 'Offline'),
          const Divider(height: 1, indent: 16),
          _SysInfoTile(label: 'Initiative', value: 'Prakriti OS v1.0'),
          const Divider(height: 1, indent: 16),
          _SysInfoTile(label: 'Contact', value: 'support@mittkhata.mp.gov.in'),
        ],
      ),
    );
  }

  Widget _buildReportIssue(BuildContext context) {
    return MKCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Having a problem? Let us know.',
            style: MKTypography.textTheme.titleSmall,
          ),
          Text(
            'समस्या है? हमें बताएं।',
            style: MKTypography.textTheme.bodySmall?.copyWith(color: MKColors.primary),
          ),
          const SizedBox(height: MKSpacing.md),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showReportDialog(context),
                  icon: const Icon(Icons.bug_report_rounded, size: 18),
                  label: const Text('Report Bug'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(MKSpacing.minTouchTarget),
                  ),
                ),
              ),
              const SizedBox(width: MKSpacing.sm),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _showRaiseTicketDialog(context),
                  icon: const Icon(Icons.support_agent_rounded, size: 18),
                  label: const Text('Raise Ticket'),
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

  void _showAction(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(MKSpacing.radiusMd)),
      ),
    );
  }

  void _showRaiseTicketDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Raise Support Ticket'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Describe your issue in detail:'),
            const SizedBox(height: MKSpacing.sm),
            TextField(
              controller: controller,
              maxLines: 4,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Describe the problem...',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              _showAction(context, 'Ticket #MK${DateTime.now().millisecond} raised successfully.');
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  void _showReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Report a Bug'),
        content: const Text(
          'Bug reports help us improve Mitti Khata.\n\n'
          'Your report will include app version, device info, and the last sync state.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              _showAction(context, 'Bug report submitted. Thank you!');
            },
            child: const Text('Send Report'),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Data classes
// ─────────────────────────────────────────────

class _HelpAction {
  final IconData icon;
  final String label;
  final String labelHindi;
  final Color color;
  final VoidCallback onTap;
  const _HelpAction({
    required this.icon,
    required this.label,
    required this.labelHindi,
    required this.color,
    required this.onTap,
  });
}

class _Faq {
  final String q;
  final String a;
  const _Faq({required this.q, required this.a});
}

class _Tutorial {
  final String title;
  final String hindi;
  final String duration;
  const _Tutorial({required this.title, required this.hindi, required this.duration});
}

// ─────────────────────────────────────────────
// System Info Tile
// ─────────────────────────────────────────────

class _SysInfoTile extends StatelessWidget {
  final String label;
  final String value;
  const _SysInfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: MKSpacing.md, vertical: MKSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: MKTypography.textTheme.bodyMedium),
          Text(
            value,
            style: MKTypography.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: MKColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
