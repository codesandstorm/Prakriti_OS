import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/features/ai_advisor/ai_provider.dart';
import 'notification_provider.dart';

/// Notification Center Screen — Re-architected with section grouping, swipe actions, bookmarking, and quick actions
class NotificationCenterScreen extends ConsumerWidget {
  const NotificationCenterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications = ref.watch(filteredNotificationsProvider);
    final selectedCategory = ref.watch(notificationCategoryProvider);

    final categories = [
      {'key': null, 'label': 'All (सभी)', 'icon': Icons.notifications_rounded},
      {'key': 'Alert', 'label': 'Alerts', 'icon': Icons.warning_rounded},
      {'key': 'Weather', 'label': 'Weather', 'icon': Icons.wb_cloudy_rounded},
      {'key': 'Scheme', 'label': 'Schemes', 'icon': Icons.account_balance_rounded},
      {'key': 'Audit', 'label': 'Inspections', 'icon': Icons.calendar_today_rounded},
      {'key': 'Farming', 'label': 'Advice', 'icon': Icons.eco_rounded},
      {'key': 'Credits', 'label': 'Rewards', 'icon': Icons.military_tech_rounded},
    ];

    // Chronological Grouping
    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));

    final List<NotificationItem> todayList = [];
    final List<NotificationItem> yesterdayList = [];
    final List<NotificationItem> earlierList = [];

    for (final notif in notifications) {
      final date = notif.date;
      if (date.year == today.year && date.month == today.month && date.day == today.day) {
        todayList.add(notif);
      } else if (date.year == yesterday.year && date.month == yesterday.month && date.day == yesterday.day) {
        yesterdayList.add(notif);
      } else {
        earlierList.add(notif);
      }
    }

    return Scaffold(
      backgroundColor: MKColors.background,
      appBar: AppBar(
        backgroundColor: MKColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: MKColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notification Center',
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: MKColors.onSurface,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(notificationsStateProvider.notifier).markAllAsRead();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All alerts marked read (सभी सूचनाएं पढ़ी गईं)'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text(
              'Mark All Read',
              style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold, color: MKColors.primary),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // Search Input Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: TextField(
              onChanged: (val) => ref.read(notificationSearchQueryProvider.notifier).state = val,
              style: const TextStyle(fontFamily: 'Inter', fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Search notifications (सूचना खोजें)...',
                prefixIcon: const Icon(Icons.search_rounded, color: MKColors.primary),
                filled: true,
                fillColor: MKColors.backgroundAlt,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),

          // Horizontal Category Filter Chips
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = selectedCategory == cat['key'];

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: Icon(
                      cat['icon'] as IconData,
                      size: 14,
                      color: isSelected ? MKColors.primary : MKColors.outline,
                    ),
                    label: Text(cat['label'] as String),
                    selected: isSelected,
                    onSelected: (_) {
                      ref.read(notificationCategoryProvider.notifier).state = cat['key'] as String?;
                    },
                    selectedColor: MKColors.primary.withValues(alpha: 0.12),
                    labelStyle: TextStyle(
                      fontFamily: 'Inter',
                      color: isSelected ? MKColors.primary : MKColors.onSurface,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      fontSize: 11,
                    ),
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Scrollable Chronological Notifications feed
          Expanded(
            child: notifications.isEmpty
                ? const Center(
                    child: Text(
                      'No alerts matching current filters (कोई सूचना नहीं है)',
                      style: TextStyle(fontFamily: 'Inter', color: MKColors.outline),
                    ),
                  )
                : CustomScrollView(
                    physics: const BouncingScrollPhysics(),
                    slivers: [
                      if (todayList.isNotEmpty) ...[
                        _buildSectionHeader('Today | आज'),
                        _buildSectionList(ref, todayList),
                      ],
                      if (yesterdayList.isNotEmpty) ...[
                        _buildSectionHeader('Yesterday | कल'),
                        _buildSectionList(ref, yesterdayList),
                      ],
                      if (earlierList.isNotEmpty) ...[
                        _buildSectionHeader('Earlier | पूर्व की सूचनाएं'),
                        _buildSectionList(ref, earlierList),
                      ],
                      const SliverToBoxAdapter(child: SizedBox(height: 120)),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
        child: Text(
          title,
          style: const TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 13,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
            color: MKColors.outline,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionList(WidgetRef ref, List<NotificationItem> list) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final notif = list[index];
            final categoryColor = _getCategoryColor(notif.category);
            final categoryIcon = _getCategoryIcon(notif.category);

            return Padding(
              key: Key(notif.id),
              padding: const EdgeInsets.only(bottom: 12),
              child: Dismissible(
                key: Key(notif.id),
                direction: DismissDirection.horizontal,
                onDismissed: (direction) {
                  if (direction == DismissDirection.startToEnd) {
                    ref.read(notificationsStateProvider.notifier).markAsRead(notif.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Marked as read!'), behavior: SnackBarBehavior.floating),
                    );
                  } else {
                    ref.read(notificationsStateProvider.notifier).deleteNotification(notif.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Notification deleted!'), behavior: SnackBarBehavior.floating),
                    );
                  }
                },
                background: Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 20),
                  decoration: BoxDecoration(
                    color: Colors.teal.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.mark_email_read_rounded, color: Colors.white),
                      SizedBox(width: 8),
                      Text('Mark Read', style: TextStyle(fontFamily: 'Inter', color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                secondaryBackground: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('Delete', style: TextStyle(fontFamily: 'Inter', color: Colors.white, fontWeight: FontWeight.bold)),
                      SizedBox(width: 8),
                      Icon(Icons.delete_sweep_rounded, color: Colors.white),
                    ],
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    ref.read(notificationsStateProvider.notifier).markAsRead(notif.id);
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: MKCard(
                    border: notif.isRead
                        ? Border.all(color: MKColors.borderGray, width: 1)
                        : Border.all(color: categoryColor.withValues(alpha: 0.25), width: 1.5),
                    color: notif.isRead ? Colors.white : categoryColor.withValues(alpha: 0.03),
                    padding: const EdgeInsets.all(16),
                    borderRadius: 20,
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Icon Badge
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: categoryColor.withValues(alpha: 0.12),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                categoryIcon,
                                color: categoryColor,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${notif.date.day}/${notif.date.month}/${notif.date.year}',
                                        style: const TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: MKColors.outline,
                                        ),
                                      ),
                                      if (!notif.isRead)
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: const BoxDecoration(
                                            color: MKColors.primary,
                                            shape: BoxShape.circle,
                                          ),
                                        )
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    notif.title,
                                    style: TextStyle(
                                      fontFamily: 'Hanken Grotesk',
                                      fontSize: 14,
                                      fontWeight: notif.isRead ? FontWeight.bold : FontWeight.w900,
                                      color: MKColors.onSurface,
                                    ),
                                  ),
                                  Text(
                                    notif.titleHindi,
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 11,
                                      color: MKColors.primary,
                                      fontWeight: notif.isRead ? FontWeight.w500 : FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    notif.body,
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 12,
                                      height: 1.4,
                                      color: notif.isRead ? MKColors.outline : MKColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        const Divider(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Bookmark / Save Action
                            TextButton.icon(
                              onPressed: () {
                                ref.read(notificationsStateProvider.notifier).toggleSaved(notif.id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(notif.isSaved ? 'Removed from saved notifications' : 'Saved for later!'),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              icon: Icon(
                                notif.isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                                color: notif.isSaved ? Colors.orange : MKColors.outline,
                                size: 16,
                              ),
                              label: Text(
                                notif.isSaved ? 'Saved' : 'Save for Later',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: notif.isSaved ? Colors.orange : MKColors.outline,
                                ),
                              ),
                            ),
                            // Quick Routing Action Buttons
                            Row(
                              children: [
                                if (notif.category == 'Weather' || notif.category == 'Farming')
                                  TextButton.icon(
                                    onPressed: () {
                                      ref.read(aiInitialQueryProvider.notifier).state = notif.title;
                                      context.go(MKRoutes.aiAdvisor);
                                    },
                                    icon: const Icon(Icons.auto_awesome_rounded, size: 14, color: MKColors.primary),
                                    label: const Text(
                                      'Ask AI',
                                      style: TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.primary),
                                    ),
                                  ),
                                if (notif.category == 'Scheme')
                                  TextButton.icon(
                                    onPressed: () {
                                      context.push(MKRoutes.govSchemes);
                                    },
                                    icon: const Icon(Icons.account_balance_rounded, size: 14, color: MKColors.primary),
                                    label: const Text(
                                      'Apply Scheme',
                                      style: TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.primary),
                                    ),
                                  ),
                                if (notif.category == 'Credits')
                                  TextButton.icon(
                                    onPressed: () {
                                      context.push(MKRoutes.walletDetails);
                                    },
                                    icon: const Icon(Icons.account_balance_wallet_rounded, size: 14, color: MKColors.primary),
                                    label: const Text(
                                      'View Wallet',
                                      style: TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.primary),
                                    ),
                                  ),
                                if (notif.category == 'Farming')
                                  TextButton.icon(
                                    onPressed: () {
                                      context.push(MKRoutes.pensionSimulator);
                                    },
                                    icon: const Icon(Icons.savings_rounded, size: 14, color: MKColors.primary),
                                    label: const Text(
                                      'View Pension',
                                      style: TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.primary),
                                    ),
                                  ),
                                if (notif.category == 'Audit' || notif.category == 'Score')
                                  TextButton.icon(
                                    onPressed: () {
                                      context.go(MKRoutes.lands);
                                    },
                                    icon: const Icon(Icons.portrait_rounded, size: 14, color: MKColors.primary),
                                    label: const Text(
                                      'View Passport',
                                      style: TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.primary),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
          childCount: list.length,
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String cat) {
    switch (cat) {
      case 'Alert': return Icons.warning_rounded;
      case 'Weather': return Icons.wb_cloudy_rounded;
      case 'Scheme': return Icons.account_balance_rounded;
      case 'Audit': return Icons.calendar_today_rounded;
      case 'Farming': return Icons.eco_rounded;
      case 'Credits': return Icons.military_tech_rounded;
      default: return Icons.star_rounded;
    }
  }

  Color _getCategoryColor(String cat) {
    switch (cat) {
      case 'Alert': return Colors.redAccent;
      case 'Weather': return Colors.blue;
      case 'Scheme': return Colors.orange;
      case 'Audit': return Colors.teal;
      case 'Farming': return Colors.green;
      case 'Credits': return Colors.purple;
      default: return MKColors.primary;
    }
  }
}
