import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';

class FilterSheet extends ConsumerWidget {
  const FilterSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedVillage = ref.watch(landsSelectedVillageProvider);
    final selectedCrop = ref.watch(landsSelectedCropProvider);
    final selectedStatus = ref.watch(landsSelectedStatusProvider);
    final sortOption = ref.watch(landsSortOptionProvider);

    final villagesList = ['Ashta', 'Ichhawar', 'Rehti', 'Nasrullaganj', 'Budhni'];
    final cropsList = ['Soybean (सोयाबीन)', 'Wheat (गेहूं)', 'Gram (चना)', 'Cotton (कपास)'];
    final statusList = ['Improving', 'Stable', 'Degrading'];

    return Container(
      padding: const EdgeInsets.all(MKSpacing.lg),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(MKSpacing.radiusLg),
          topRight: Radius.circular(MKSpacing.radiusLg),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filters (फ़िल्टर)',
                  style: MKTypography.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    ref.read(landsSelectedVillageProvider.notifier).state = null;
                    ref.read(landsSelectedCropProvider.notifier).state = null;
                    ref.read(landsSelectedStatusProvider.notifier).state = null;
                    ref.read(landsSortOptionProvider.notifier).state = LandsSortOption.scoreHighToLow;
                  },
                  child: const Text('Reset All (हटाएं)'),
                )
              ],
            ),
            const SizedBox(height: MKSpacing.md),

            // Sorting Options
            Text('Sort By (क्रमबद्ध करें)', style: MKTypography.textTheme.titleSmall),
            const SizedBox(height: MKSpacing.sm),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _ChoiceChip(
                  label: 'Score: High to Low',
                  selected: sortOption == LandsSortOption.scoreHighToLow,
                  onSelected: () => ref.read(landsSortOptionProvider.notifier).state = LandsSortOption.scoreHighToLow,
                ),
                _ChoiceChip(
                  label: 'Score: Low to High',
                  selected: sortOption == LandsSortOption.scoreLowToHigh,
                  onSelected: () => ref.read(landsSortOptionProvider.notifier).state = LandsSortOption.scoreLowToHigh,
                ),
                _ChoiceChip(
                  label: 'Area: Large to Small',
                  selected: sortOption == LandsSortOption.areaLargeToSmall,
                  onSelected: () => ref.read(landsSortOptionProvider.notifier).state = LandsSortOption.areaLargeToSmall,
                ),
                _ChoiceChip(
                  label: 'Khasra Number',
                  selected: sortOption == LandsSortOption.khasraNumber,
                  onSelected: () => ref.read(landsSortOptionProvider.notifier).state = LandsSortOption.khasraNumber,
                ),
              ],
            ),
            const SizedBox(height: MKSpacing.lg),

            // Villages filter
            Text('Village (ग्राम)', style: MKTypography.textTheme.titleSmall),
            const SizedBox(height: MKSpacing.sm),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: villagesList.map((village) {
                return _ChoiceChip(
                  label: village,
                  selected: selectedVillage == village,
                  onSelected: () => ref.read(landsSelectedVillageProvider.notifier).state = 
                      selectedVillage == village ? null : village,
                );
              }).toList(),
            ),
            const SizedBox(height: MKSpacing.lg),

            // Crops filter
            Text('Crop (फसल)', style: MKTypography.textTheme.titleSmall),
            const SizedBox(height: MKSpacing.sm),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: cropsList.map((crop) {
                return _ChoiceChip(
                  label: crop,
                  selected: selectedCrop == crop,
                  onSelected: () => ref.read(landsSelectedCropProvider.notifier).state = 
                      selectedCrop == crop ? null : crop,
                );
              }).toList(),
            ),
            const SizedBox(height: MKSpacing.lg),

            // Status filter
            Text('Soil Status (स्थिति)', style: MKTypography.textTheme.titleSmall),
            const SizedBox(height: MKSpacing.sm),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: statusList.map((status) {
                return _ChoiceChip(
                  label: status,
                  selected: selectedStatus == status,
                  onSelected: () => ref.read(landsSelectedStatusProvider.notifier).state = 
                      selectedStatus == status ? null : status,
                );
              }).toList(),
            ),

            const SizedBox(height: MKSpacing.xxl),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: MKColors.primary,
                  foregroundColor: MKColors.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Apply Filters (लागू करें)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: MKSpacing.lg),
          ],
        ),
      ),
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _ChoiceChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      selectedColor: MKColors.primaryContainer,
      labelStyle: TextStyle(
        color: selected ? MKColors.primary : MKColors.onSurface,
        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }
}
