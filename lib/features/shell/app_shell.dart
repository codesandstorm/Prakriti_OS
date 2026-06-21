import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/shared/components/navigation/mk_drawer.dart';
import 'package:mitti_khata/features/presentation/presentation_provider.dart';
import 'package:mitti_khata/core/routing/route_names.dart';

/// AppShell — Hospitality Modernism Premium Floating Dock Navigation
class AppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AppShell({super.key, required this.navigationShell});

  static const List<_NavTab> _tabs = [
    _NavTab(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Home',
    ),
    _NavTab(
      icon: Icons.landscape_outlined,
      activeIcon: Icons.landscape_rounded,
      label: 'Lands',
    ),
    _NavTab(
      icon: Icons.timeline_outlined,
      activeIcon: Icons.timeline_rounded,
      label: 'Timeline',
    ),
    _NavTab(
      icon: Icons.auto_awesome_outlined,
      activeIcon: Icons.auto_awesome_rounded,
      label: 'AI',
    ),
    _NavTab(
      icon: Icons.grid_view_outlined,
      activeIcon: Icons.grid_view_rounded,
      label: 'More',
    ),
  ];

  void _onTabTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final presState = ref.watch(presentationProvider);

        return Scaffold(
          extendBody: true, // Content flows behind the floating navigation bar
          drawer: const MKDrawer(),
          body: Stack(
            children: [
              navigationShell,
              if (presState.isActive)
                Positioned(
                  right: 16,
                  top: MediaQuery.paddingOf(context).top + 60,
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(30),
                    color: const Color(0xFF1E1715),
                    child: InkWell(
                      onTap: () {
                        context.go(MKRoutes.presentation);
                      },
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: MKColors.primary.withValues(alpha: 0.5),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.greenAccent,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Return to Pitch',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          bottomNavigationBar: _MKBottomNav(
            currentIndex: navigationShell.currentIndex,
            onTap: _onTabTap,
            tabs: _tabs,
          ),
          floatingActionButton: navigationShell.currentIndex == 0
              ? const _QuickActionFab()
              : null,
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// Custom Floating Glassmorphic Nav Bar
// ─────────────────────────────────────────────
class _MKBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<_NavTab> tabs;

  const _MKBottomNav({
    required this.currentIndex,
    required this.onTap,
    required this.tabs,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          height: 76,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.6),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1F2937).withValues(alpha: 0.08),
                blurRadius: 24,
                spreadRadius: 2,
                offset: const Offset(0, 8),
              )
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: tabs.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final tab = entry.value;
                    final isSelected = idx == currentIndex;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Feedback.forLongPress is sometimes slow on web, simple haptic might be better, but sticking to request
                          Feedback.forLongPress(context);
                          onTap(idx);
                        },
                        behavior: HitTestBehavior.opaque,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeOutCubic,
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected 
                                      ? MKColors.primary.withValues(alpha: 0.12) 
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: AnimatedScale(
                                  duration: const Duration(milliseconds: 250),
                                  scale: isSelected ? 1.15 : 1.0,
                                  child: Icon(
                                    isSelected ? tab.activeIcon : tab.icon,
                                    color: isSelected ? MKColors.primary : MKColors.outline,
                                    size: 24,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeOut,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 10,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                                  color: isSelected ? MKColors.primary : MKColors.outline,
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(tab.label),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Quick Action FAB
// ─────────────────────────────────────────────
class _QuickActionFab extends StatelessWidget {
  const _QuickActionFab();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 96),
      child: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () {
          _showQuickActions(context);
        },
        backgroundColor: MKColors.primary,
        foregroundColor: Colors.white,
        elevation: 6,
        child: const Icon(Icons.add_rounded, size: 28),
      ),
    );
  }

  void _showQuickActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) => const _QuickActionSheet(),
    );
  }
}

class _QuickActionSheet extends StatelessWidget {
  const _QuickActionSheet();

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + bottomPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: MKColors.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
  
            const Text(
              'Report Environmental Action',
              style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
  
            // Action items
            ..._quickActions.map((action) => _QuickActionItem(action: action)),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  static const List<_QuickAction> _quickActions = [
    _QuickAction(
      icon: Icons.park_rounded,
      label: 'Tree Planted',
      color: MKColors.primary,
      credits: '+4 credits per tree',
    ),
    _QuickAction(
      icon: Icons.water_rounded,
      label: 'Water Structure Built',
      color: MKColors.tertiary,
      credits: '+80 credits',
    ),
    _QuickAction(
      icon: Icons.local_fire_department_rounded,
      label: 'Zero Burning Report',
      color: Colors.amber,
      credits: '+50 credits/month',
    ),
    _QuickAction(
      icon: Icons.science_rounded,
      label: 'Soil Test',
      color: MKColors.secondary,
      credits: '+100 credits',
    ),
  ];
}

class _QuickAction {
  final IconData icon;
  final String label;
  final Color color;
  final String credits;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.credits,
  });
}

class _QuickActionItem extends StatelessWidget {
  final _QuickAction action;

  const _QuickActionItem({required this.action});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: action.color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(action.icon, color: action.color, size: 24),
      ),
      title: Text(
        action.label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 14, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        action.credits,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          color: MKColors.outline,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 14,
        color: MKColors.outline,
      ),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${action.label} logged successfully!'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      contentPadding: EdgeInsets.zero,
    );
  }
}

class _NavTab {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _NavTab({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}
