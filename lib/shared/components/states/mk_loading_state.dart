import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/shared/components/animations/mk_shimmer.dart';

/// Mitti Khata Loading State Widgets
/// Skeleton screens using shimmer for perceived performance.

// ─────────────────────────────────────────────
// Generic Loading Page
// ─────────────────────────────────────────────
class MKLoadingPage extends StatelessWidget {
  const MKLoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Home Screen Skeleton
// ─────────────────────────────────────────────
class MKHomeLoadingSkeleton extends StatelessWidget {
  const MKHomeLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(MKSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: MKSpacing.md),
          // Greeting
          const MKShimmerBox(width: 200, height: 28, borderRadius: 8),
          const SizedBox(height: MKSpacing.xs),
          const MKShimmerBox(width: 140, height: 18, borderRadius: 6),
          const SizedBox(height: MKSpacing.xl),

          // Hero score card
          const MKShimmerBox(
            width: double.infinity,
            height: 240,
            borderRadius: MKSpacing.radiusLg,
          ),
          const SizedBox(height: MKSpacing.md),

          // Quick actions
          const Row(
            children: [
              Expanded(
                child: MKShimmerBox(
                  width: double.infinity,
                  height: 88,
                  borderRadius: MKSpacing.radiusMd,
                ),
              ),
              SizedBox(width: MKSpacing.sm),
              Expanded(
                child: MKShimmerBox(
                  width: double.infinity,
                  height: 88,
                  borderRadius: MKSpacing.radiusMd,
                ),
              ),
              SizedBox(width: MKSpacing.sm),
              Expanded(
                child: MKShimmerBox(
                  width: double.infinity,
                  height: 88,
                  borderRadius: MKSpacing.radiusMd,
                ),
              ),
            ],
          ),
          const SizedBox(height: MKSpacing.md),

          // Recent events
          const MKShimmerBox(width: 140, height: 20, borderRadius: 6),
          const SizedBox(height: MKSpacing.md),
          ...List.generate(3, (i) => _EventItemSkeleton()),
        ],
      ),
    );
  }
}

class _EventItemSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: MKSpacing.sm),
      child: Row(
        children: [
          MKShimmerCircle(size: 44),
          SizedBox(width: MKSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MKShimmerBox(width: double.infinity, height: 16),
                SizedBox(height: MKSpacing.xs),
                MKShimmerBox(width: 120, height: 12, borderRadius: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Land Card Skeleton
// ─────────────────────────────────────────────
class MKLandCardSkeleton extends StatelessWidget {
  const MKLandCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const MKShimmerBox(
      width: double.infinity,
      height: 140,
      borderRadius: MKSpacing.radiusMd,
    );
  }
}

// ─────────────────────────────────────────────
// List Item Skeleton
// ─────────────────────────────────────────────
class MKListItemSkeleton extends StatelessWidget {
  const MKListItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MKSpacing.md,
        vertical: MKSpacing.sm,
      ),
      child: Row(
        children: [
          MKShimmerCircle(size: 48),
          SizedBox(width: MKSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MKShimmerBox(width: double.infinity, height: 18),
                SizedBox(height: MKSpacing.xs),
                MKShimmerBox(width: 180, height: 14, borderRadius: 4),
              ],
            ),
          ),
          SizedBox(width: MKSpacing.md),
          MKShimmerBox(width: 50, height: 50, borderRadius: 8),
        ],
      ),
    );
  }
}
