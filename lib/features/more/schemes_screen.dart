import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import 'package:mitti_khata/shared/components/buttons/mk_button.dart';
import 'package:mitti_khata/shared/components/navigation/mk_app_bar.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/features/ai_advisor/ai_provider.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'schemes_provider.dart';

class GovSchemesScreen extends ConsumerStatefulWidget {
  const GovSchemesScreen({super.key});

  @override
  ConsumerState<GovSchemesScreen> createState() => _GovSchemesScreenState();
}

class _GovSchemesScreenState extends ConsumerState<GovSchemesScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final schemes = ref.watch(filteredGovSchemesProvider);
    final activeApplied = ref.watch(schemeAppliedFilterProvider);
    final activeCategory = ref.watch(schemeCategoryFilterProvider);
    final isBookmarkedOnly = ref.watch(schemeBookmarkedFilterProvider);

    final categories = [
      {'key': null, 'label': 'All (सभी)', 'icon': Icons.grid_view_rounded},
      {'key': 'Pension', 'label': 'Pension (पेंशन)', 'icon': Icons.savings_rounded},
      {'key': 'Subsidy', 'label': 'Subsidy (सब्सिडी)', 'icon': Icons.monetization_on_rounded},
      {'key': 'Water', 'label': 'Water (जल)', 'icon': Icons.water_drop_rounded},
      {'key': 'Forestry', 'label': 'Forestry (वानिकी)', 'icon': Icons.park_rounded},
    ];

    final statusFilters = [
      {'key': null, 'label': 'All Schemes (सभी)'},
      {'key': false, 'label': 'Eligible (योग्य)'},
      {'key': true, 'label': 'Applied (आवेदन किए गए)'},
    ];

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: const MKAppBar(
        title: 'Government Schemes',
        subtitle: 'सरकारी योजनाएं और लाभ',
        showBackButton: true,
      ),
      body: Column(
        children: [
          // ── Search Bar & Bookmark Toggle ──
          Padding(
            padding: const EdgeInsets.fromLTRB(MKSpacing.lg, MKSpacing.md, MKSpacing.lg, 0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) {
                      ref.read(schemeFilterQueryProvider.notifier).state = val;
                    },
                    decoration: InputDecoration(
                      hintText: 'Search schemes (योजना खोजें)...',
                      prefixIcon: const Icon(Icons.search_rounded, color: MKColors.outline),
                      filled: true,
                      fillColor: Theme.of(context).cardColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                        borderSide: BorderSide(color: MKColors.outline.withValues(alpha: 0.2)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                        borderSide: BorderSide(color: MKColors.outline.withValues(alpha: 0.15)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                        borderSide: const BorderSide(color: MKColors.primary, width: 1.5),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                  ),
                ),
                const SizedBox(width: MKSpacing.sm),
                IconButton(
                  onPressed: () {
                    ref.read(schemeBookmarkedFilterProvider.notifier).state = !isBookmarkedOnly;
                  },
                  icon: Icon(
                    isBookmarkedOnly ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    color: isBookmarkedOnly ? MKColors.primary : MKColors.outline,
                  ),
                  tooltip: 'Show Bookmarked Only',
                  style: IconButton.styleFrom(
                    backgroundColor: isBookmarkedOnly ? MKColors.primaryContainer : Colors.transparent,
                    padding: const EdgeInsets.all(12),
                  ),
                ),
              ],
            ),
          ),

          // ── Categories List ──
          const SizedBox(height: MKSpacing.sm),
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = activeCategory == cat['key'];

                return Padding(
                  key: Key('cat_${cat['key']}'),
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: Icon(
                      cat['icon'] as IconData,
                      size: 16,
                      color: isSelected ? MKColors.primary : MKColors.outline,
                    ),
                    label: Text(cat['label'] as String),
                    selected: isSelected,
                    onSelected: (_) {
                      ref.read(schemeCategoryFilterProvider.notifier).state = cat['key'] as String?;
                    },
                    selectedColor: MKColors.primaryContainer,
                    labelStyle: TextStyle(
                      color: isSelected ? MKColors.primary : MKColors.onSurface,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12,
                    ),
                    side: BorderSide(
                      color: isSelected ? MKColors.primary.withValues(alpha: 0.3) : MKColors.outline.withValues(alpha: 0.2),
                    ),
                  ),
                );
              },
            ),
          ),

          // ── Status Filter Chips ──
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
              itemCount: statusFilters.length,
              itemBuilder: (context, index) {
                final tab = statusFilters[index];
                final isSelected = activeApplied == tab['key'];

                return Padding(
                  key: Key('status_${tab['key']}'),
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(tab['label'] as String),
                    selected: isSelected,
                    onSelected: (_) {
                      ref.read(schemeAppliedFilterProvider.notifier).state = tab['key'] as bool?;
                    },
                    selectedColor: MKColors.primaryContainer,
                    labelStyle: TextStyle(
                      color: isSelected ? MKColors.primary : MKColors.onSurface,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 11,
                    ),
                    side: BorderSide.none,
                  ),
                );
              },
            ),
          ),

          // ── Schemes List ──
          Expanded(
            child: schemes.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(MKSpacing.lg),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.account_balance_rounded, size: 64, color: MKColors.outline),
                          const SizedBox(height: MKSpacing.md),
                          Text(
                            'No schemes found\n(कोई योजना नहीं मिली)',
                            textAlign: TextAlign.center,
                            style: MKTypography.textTheme.bodyLarge?.copyWith(color: MKColors.outline),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(MKSpacing.lg),
                    physics: const BouncingScrollPhysics(),
                    itemCount: schemes.length > 50 ? 50 : schemes.length,
                    itemBuilder: (context, index) {
                      final scheme = schemes[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: MKSpacing.md),
                        child: _SchemeCard(scheme: scheme),
                      ).animate().fadeIn(delay: (index * 80).ms).slideY(begin: 0.05, end: 0);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SchemeCard extends ConsumerWidget {
  final GovScheme scheme;

  const _SchemeCard({required this.scheme});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MKCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header Row ──
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: MKColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
                ),
                child: Icon(
                  _getCategoryIcon(scheme.category),
                  color: MKColors.primary,
                  size: 26,
                ),
              ),
              const SizedBox(width: MKSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      scheme.title,
                      style: MKTypography.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      scheme.titleHindi,
                      style: const TextStyle(color: MKColors.primary, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      scheme.department,
                      style: MKTypography.textTheme.bodySmall?.copyWith(color: MKColors.outline),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  scheme.isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: scheme.isBookmarked ? MKColors.primary : MKColors.outline,
                ),
                onPressed: () {
                  ref.read(govSchemesProvider.notifier).toggleBookmark(scheme.id);
                },
                tooltip: 'Bookmark Scheme',
              )
            ],
          ),

          const SizedBox(height: MKSpacing.md),

          // ── Description ──
          Text(
            scheme.overview,
            style: MKTypography.textTheme.bodyMedium?.copyWith(height: 1.4),
          ),

          const SizedBox(height: MKSpacing.md),

          // ── Benefit Box ──
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.25)),
            ),
            child: Row(
              children: [
                const Icon(Icons.stars_rounded, color: Colors.amber, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Benefit: ${scheme.incentiveText}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.amber),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: MKSpacing.md),

          // ── Required Documents Section ──
          Text(
            'Documents Required (आवश्यक दस्तावेज):',
            style: MKTypography.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold, color: MKColors.outline),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: scheme.requiredDocuments.map((doc) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: MKColors.outline.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle_outline_rounded, size: 10, color: MKColors.outline),
                    const SizedBox(width: 4),
                    Text(doc, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: MKColors.onSurfaceVariant)),
                  ],
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: MKSpacing.lg),

          // ── Actions ──
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MKOutlineButton(
                label: 'AI Explain (AI से समझें)',
                icon: Icons.chat_bubble_outline_rounded,
                fullWidth: true,
                onPressed: () {
                  // Pre-fill prompt context for Gemini
                  final prompt = 'Explain the government scheme "${scheme.title}" (${scheme.titleHindi}) details, benefits, eligibility, and documents required. How can I apply for it?';
                  ref.read(aiInitialQueryProvider.notifier).state = prompt;
                  context.go(MKRoutes.aiAdvisor);
                },
              ),
              const SizedBox(height: 8),
              scheme.isApplied
                  ? const MKSecondaryButton(
                      label: 'Applied',
                      fullWidth: true,
                      onPressed: null,
                      icon: Icons.check_circle_rounded,
                    )
                  : MKPrimaryButton(
                      label: 'Apply Yojna',
                      fullWidth: true,
                      onPressed: () {
                        ref.read(govSchemesProvider.notifier).applyScheme(scheme.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Successfully applied for ${scheme.title}!'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String cat) {
    switch (cat) {
      case 'Pension': return Icons.savings_rounded;
      case 'Subsidy': return Icons.monetization_on_rounded;
      case 'Water': return Icons.water_drop_rounded;
      case 'Forestry': return Icons.park_rounded;
      default: return Icons.gavel_rounded;
    }
  }
}
