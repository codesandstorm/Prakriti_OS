import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';
import 'package:mitti_khata/shared/components/navigation/mk_app_bar.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import 'package:mitti_khata/features/timeline/timeline_provider.dart';

/// Timeline Screen — Hospitality Modernism Redesign
class TimelineScreen extends ConsumerStatefulWidget {
  const TimelineScreen({super.key});

  @override
  ConsumerState<TimelineScreen> createState() => _TimelineScreenState();
}

class _TimelineScreenState extends ConsumerState<TimelineScreen> {
  int _selectedPeriod = 3; // Default to 'All Time'
  int _selectedEventType = 0; // Default to 'All'

  static const List<String> _periods = [
    'This Month',
    'This Season',
    'This Year',
    'All Time',
  ];

  static const List<_EventTypeFilter> _eventTypes = [
    _EventTypeFilter(label: 'All', icon: Icons.list_rounded),
    _EventTypeFilter(label: 'Satellite', icon: Icons.satellite_alt_rounded),
    _EventTypeFilter(label: 'Soil Audit', icon: Icons.science_rounded),
    _EventTypeFilter(label: 'Plantation', icon: Icons.park_rounded),
    _EventTypeFilter(label: 'Rewards', icon: Icons.wallet_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final allEvents = ref.watch(timelineEventsProvider);

    // Apply Period Filter
    final now = DateTime.now();
    List<LandJourneyEvent> filtered = allEvents.where((e) {
      if (_selectedPeriod == 0) {
        return now.difference(e.date).inDays <= 30;
      } else if (_selectedPeriod == 1) {
        return now.difference(e.date).inDays <= 90;
      } else if (_selectedPeriod == 2) {
        return now.difference(e.date).inDays <= 365;
      }
      return true; // All Time
    }).toList();

    // Apply Event Type Filter
    if (_selectedEventType > 0) {
      final typeLabel = _eventTypes[_selectedEventType].label;
      filtered = filtered.where((e) {
        if (typeLabel == 'Satellite') return e.category == 'Verification';
        if (typeLabel == 'Soil Audit') return e.category == 'Inspection';
        if (typeLabel == 'Plantation') return e.category == 'Plantation';
        if (typeLabel == 'Rewards') return e.category == 'Reward';
        return true;
      }).toList();
    }

    return Scaffold(
      backgroundColor: MKColors.background,
      appBar: MKAppBar(
        backgroundColor: MKColors.primary,
        foregroundColor: Colors.white,
        title: 'Environmental Journey',
        subtitle: 'टाइमलाइन',
        actions: [
          IconButton(
            icon: const Icon(Icons.download_rounded, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Downloading environmental ledger statement...'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            tooltip: 'Download PDF',
          ),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Period & Event Type Filters ──
          SliverToBoxAdapter(
            child: Container(
              color: MKColors.primary,
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                children: [
                  _PeriodFilter(
                    selected: _selectedPeriod,
                    options: _periods,
                    onChanged: (i) => setState(() => _selectedPeriod = i),
                  ).animate().fadeIn(),
                  _EventTypeRow(
                    selected: _selectedEventType,
                    types: _eventTypes,
                    onChanged: (i) => setState(() => _selectedEventType = i),
                  ).animate().fadeIn(delay: 50.ms),
                ],
              ),
            ),
          ),

          // ── Timeline events list ──
          if (filtered.isEmpty)
            const SliverFillRemaining(
              child: Center(
                child: Text(
                  'No events found for this filter (कोई गतिविधि नहीं मिली)',
                  style: TextStyle(fontFamily: 'Inter', color: MKColors.outline),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 120),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final event = filtered[index];
                    final dateStr = '${event.date.day}/${event.date.month}/${event.date.year}';
                    final prevDateStr = index > 0 
                        ? '${filtered[index - 1].date.day}/${filtered[index - 1].date.month}/${filtered[index - 1].date.year}'
                        : null;
                    final showDate = dateStr != prevDateStr;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (showDate) ...[
                          if (index > 0) const SizedBox(height: 16),
                          _DateHeader(date: dateStr),
                          const SizedBox(height: 12),
                        ],
                        _TimelineEventCard(
                          event: event,
                          delay: index < 8 ? index * 50 : 0,
                          isLast: index == filtered.length - 1,
                        ),
                      ],
                    );
                  },
                  childCount: filtered.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Period filter chips
class _PeriodFilter extends StatelessWidget {
  final int selected;
  final List<String> options;
  final ValueChanged<int> onChanged;

  const _PeriodFilter({
    required this.selected,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: Row(
        children: options.asMap().entries.map((e) {
          final isSelected = e.key == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(e.value),
              selected: isSelected,
              onSelected: (_) => onChanged(e.key),
              selectedColor: Colors.white.withValues(alpha: 0.2),
              backgroundColor: Colors.white.withValues(alpha: 0.05),
              labelStyle: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                color: isSelected ? Colors.white : Colors.white70,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
              side: BorderSide.none,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// Event type filter
class _EventTypeRow extends StatelessWidget {
  final int selected;
  final List<_EventTypeFilter> types;
  final ValueChanged<int> onChanged;

  const _EventTypeRow({
    required this.selected,
    required this.types,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
      child: Row(
        children: types.asMap().entries.map((e) {
          final isSelected = e.key == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              avatar: Icon(
                e.value.icon,
                size: 16,
                color: isSelected ? Colors.white : Colors.white70,
              ),
              label: Text(e.value.label),
              selected: isSelected,
              onSelected: (_) => onChanged(e.key),
              selectedColor: Colors.white.withValues(alpha: 0.2),
              backgroundColor: Colors.white.withValues(alpha: 0.05),
              labelStyle: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                color: isSelected ? Colors.white : Colors.white70,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
              side: BorderSide.none,
              showCheckmark: false,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// Date header
class _DateHeader extends StatelessWidget {
  final String date;

  const _DateHeader({required this.date});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: MKColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            date,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: MKColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 8),
        const Expanded(
          child: Divider(color: MKColors.borderGray),
        ),
      ],
    );
  }
}

// Timeline event card
class _TimelineEventCard extends StatelessWidget {
  final LandJourneyEvent event;
  final int delay;
  final bool isLast;

  const _TimelineEventCard({
    required this.event,
    required this.delay,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final categoryColor = _getCategoryColor(event.category);
    final categoryIcon = _getCategoryIcon(event.category);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline line + dot
          SizedBox(
            width: 48,
            child: Column(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: categoryColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: categoryColor.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(categoryIcon, color: categoryColor, size: 18),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: MKColors.borderGray,
                    ),
                  ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: 12,
                bottom: isLast ? 0 : 20,
              ),
              child: MKCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                event.titleHindi,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11,
                                  color: categoryColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                event.title,
                                style: const TextStyle(
                                  fontFamily: 'Hanken Grotesk',
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: MKColors.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (event.category == 'Reward')
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: MKColors.emeraldGreen.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Text(
                              '+500 Credits',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 11,
                                color: MKColors.emeraldGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      event.description,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: MKColors.onSurfaceVariant,
                      ),
                    ),
                    if (event.descriptionHindi.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        event.descriptionHindi,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 11,
                          color: MKColors.outline,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: (event.verificationStatus == 'Verified' 
                                ? MKColors.emeraldGreen 
                                : MKColors.secondary).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            event.verificationStatus,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 11,
                              color: event.verificationStatus == 'Verified' 
                                  ? MKColors.emeraldGreen 
                                  : MKColors.secondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (event.officerName.isNotEmpty)
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                'Inspector: ${event.officerName}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11,
                                  color: MKColors.outline,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: delay))
        .slideX(begin: 0.05, end: 0, delay: Duration(milliseconds: delay));
  }

  IconData _getCategoryIcon(String cat) {
    switch (cat) {
      case 'Plantation': return Icons.park_rounded;
      case 'Inspection': return Icons.science_rounded;
      case 'Verification': return Icons.satellite_alt_rounded;
      case 'Reward': return Icons.monetization_on_rounded;
      default: return Icons.star_rounded;
    }
  }

  Color _getCategoryColor(String cat) {
    switch (cat) {
      case 'Plantation': return MKColors.primary;
      case 'Inspection': return MKColors.secondary;
      case 'Verification': return MKColors.tertiary;
      case 'Reward': return MKColors.sunsetOrange;
      default: return MKColors.primary;
    }
  }
}

class _EventTypeFilter {
  final String label;
  final IconData icon;

  const _EventTypeFilter({required this.label, required this.icon});
}
