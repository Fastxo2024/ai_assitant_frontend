import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_navigation_provider.dart';

/// Minimalist bottom navigation bar with icon-only design
class AppBottomNavigation extends ConsumerWidget {
  const AppBottomNavigation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navigationState = ref.watch(navigationProvider);
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.only(bottom: 20, left: 24, right: 24, top: 8),
      color: theme.scaffoldBackgroundColor,
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _NavItem(
              icon: Icons.home_outlined,
              selectedIcon: Icons.home_rounded,
              isSelected: navigationState.currentIndex == 0,
              onTap: () => ref.read(navigationProvider.notifier).setIndex(0),
            ),
            _NavItem(
              icon: Icons.folder_outlined,
              selectedIcon: Icons.folder_rounded,
              isSelected: navigationState.currentIndex == 1,
              onTap: () => ref.read(navigationProvider.notifier).setIndex(1),
            ),
            _NavItem(
              icon: Icons.chat_bubble_outline,
              selectedIcon: Icons.chat_bubble,
              isSelected: navigationState.currentIndex == 2,
              onTap: () => ref.read(navigationProvider.notifier).setIndex(2),
            ),
            _NavItem(
              icon: Icons.checklist_outlined,
              selectedIcon: Icons.checklist_rounded,
              isSelected: navigationState.currentIndex == 3,
              onTap: () => ref.read(navigationProvider.notifier).setIndex(3),
            ),
            _NavItem(
              icon: Icons.person_outline_rounded,
              selectedIcon: Icons.person_rounded,
              isSelected: navigationState.currentIndex == 4,
              onTap: () => ref.read(navigationProvider.notifier).setIndex(4),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 60,
          height: 60,
          alignment: Alignment.center,
          child: Icon(
            isSelected ? selectedIcon : icon,
            size: 28,
            color: isSelected
                ? theme.colorScheme.primary
                : theme.textTheme.bodySmall?.color?.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }
}
