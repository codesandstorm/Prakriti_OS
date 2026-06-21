import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';

class SearchHeader extends ConsumerWidget {
  final VoidCallback onFilterTap;

  const SearchHeader({super.key, required this.onFilterTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(landsSearchQueryProvider);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: MKSpacing.lg,
        vertical: MKSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (val) => ref.read(landsSearchQueryProvider.notifier).state = val,
              decoration: InputDecoration(
                hintText: 'Search Khasra or Village (खोजें)...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          ref.read(landsSearchQueryProvider.notifier).state = '';
                        },
                      )
                    : null,
                filled: true,
                fillColor: MKColors.surfaceContainerLow,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: MKSpacing.md,
                  vertical: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: MKSpacing.sm),
          
          // Filter Button
          InkWell(
            onTap: onFilterTap,
            borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
            child: Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: MKColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
              ),
              child: const Icon(
                Icons.tune_rounded,
                color: MKColors.primary,
              ),
            ),
          )
        ],
      ),
    );
  }
}
