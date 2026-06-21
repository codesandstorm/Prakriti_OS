import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';

import 'global_search_sheet.dart';

/// Mitti Khata App Bar
/// Premium government-grade app bar with support for
/// large title, actions, and offline indicator.
class MKAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget? leading;
  final bool showBackButton;
  final bool centerTitle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool showOfflineBadge;
  final PreferredSizeWidget? bottom;

  const MKAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.leading,
    this.showBackButton = false,
    this.centerTitle = false,
    this.backgroundColor,
    this.foregroundColor,
    this.showOfflineBadge = false,
    this.bottom,
  });

  @override
  Size get preferredSize => Size.fromHeight(
        MKSpacing.appBarHeight + (bottom?.preferredSize.height ?? 0),
      );

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final List<Widget> finalActions = actions != null ? List.from(actions!) : [];
    if (finalActions.isEmpty && !showBackButton) {
      finalActions.add(
        IconButton(
          icon: const Icon(Icons.search_rounded),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => const GlobalSearchSheet(),
            );
          },
          tooltip: 'Search',
        ),
      );
    }

    return AppBar(
      backgroundColor: backgroundColor ??
          (isDark ? MKColors.darkSurface : MKColors.surface),
      foregroundColor: foregroundColor,
      elevation: 0,
      scrolledUnderElevation: 2,
      centerTitle: centerTitle,
      leading: leading ??
          (showBackButton
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: 'Back',
                  color: foregroundColor,
                )
              : null),
      title: Column(
        crossAxisAlignment:
            centerTitle ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: foregroundColor,
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (showOfflineBadge) ...[
                const SizedBox(width: MKSpacing.sm),
                _OfflineBadge(),
              ],
            ],
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: foregroundColor?.withValues(alpha: 0.7) ?? MKColors.onSurfaceVariant,
                  ),
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
      actions: finalActions,
      bottom: bottom,
    );
  }
}

/// Offline badge indicator
class _OfflineBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: MKSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: MKColors.warning.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
        border: Border.all(
          color: MKColors.warning.withValues(alpha: 0.4),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.wifi_off_rounded,
            size: 10,
            color: MKColors.warning,
          ),
          const SizedBox(width: 3),
          Text(
            'Offline',
            style: MKTypography.textTheme.labelSmall?.copyWith(
              color: MKColors.warning,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }
}

/// Sliver App Bar version for scrollable screens
class MKSliverAppBar extends StatelessWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? flexibleSpace;
  final double expandedHeight;
  final bool pinned;
  final bool floating;

  const MKSliverAppBar({
    super.key,
    required this.title,
    this.actions,
    this.flexibleSpace,
    this.expandedHeight = 120,
    this.pinned = true,
    this.floating = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SliverAppBar(
      expandedHeight: expandedHeight,
      pinned: pinned,
      floating: floating,
      backgroundColor: isDark ? MKColors.darkSurface : MKColors.surface,
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
      actions: actions,
      flexibleSpace: flexibleSpace ??
          FlexibleSpaceBar(
            title: null,
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    MKColors.primaryContainer.withValues(alpha: 0.3),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
    );
  }
}
