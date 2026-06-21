import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'widgets/land_card.dart';
import 'widgets/search_header.dart';
import 'widgets/filter_sheet.dart';

/// Lands List Screen — Hospitality Modernism Redesign
class LandsScreen extends ConsumerWidget {
  const LandsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lands = ref.watch(filteredLandsProvider);

    final totalArea = lands.fold<double>(
      0,
      (sum, l) => sum + l.areaHectares,
    );
    final avgScore = lands.isEmpty
        ? 0
        : (lands.fold<int>(0, (sum, l) => sum + l.prakritiScore) / lands.length).round();

    return Scaffold(
      backgroundColor: MKColors.background,
      appBar: AppBar(
        backgroundColor: MKColors.background,
        elevation: 0,
        title: const Text(
          'My Lands (मेरी ज़मीन)',
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: MKColors.onSurface,
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 84),
        child: FloatingActionButton.extended(
          backgroundColor: MKColors.primary,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_rounded),
          label: const Text(
            'Register Land (खाता जोड़ें)',
            style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold),
          ),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Land registration is verified instantly offline via Patwari API.'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        ),
      ),
      body: Column(
        children: [
          // Search & Filter header
          SearchHeader(
            onFilterTap: () => _showFilters(context),
          ),

          // Total Stats summary bar (using background-alt and clean border)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: MKColors.tertiary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: MKColors.borderGray, width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _SummaryItem(
                    label: 'Parcels (खेत)',
                    value: '${lands.length}',
                  ),
                  _SummaryItem(
                    label: 'Total Area (क्षेत्र)',
                    value: '${totalArea.toStringAsFixed(1)} Ha',
                  ),
                  _SummaryItem(
                    label: 'Avg. Score (स्कोर)',
                    value: '$avgScore/100',
                  ),
                ],
              ),
            ),
          ),

          // Lands List
          Expanded(
            child: lands.isEmpty
                ? const Center(
                    child: Text(
                      'No matching lands found (कोई खेत नहीं मिला)',
                      style: TextStyle(fontFamily: 'Inter', color: MKColors.outline),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 160),
                    physics: const BouncingScrollPhysics(),
                    itemCount: lands.length,
                    itemBuilder: (context, index) {
                      final land = lands[index];
                      return LandCard(
                        land: land,
                        onTap: () {
                          ref.read(selectedLandIdProvider.notifier).state = land.id;
                          context.go('${MKRoutes.lands}/${land.id}');
                        },
                      ).animate()
                       .fadeIn(duration: 300.ms, delay: (index * 40).ms)
                       .slideY(begin: 0.05, end: 0, delay: (index * 40).ms);
                    },
                  ),
          )
        ],
      ),
    );
  }

  void _showFilters(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      builder: (context) => const FilterSheet(),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: MKColors.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            color: MKColors.outline,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
