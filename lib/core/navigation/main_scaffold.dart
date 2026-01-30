import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/projects/presentation/screens/projects_screen.dart';
import '../../features/chat/presentation/screens/chat_screen.dart';
import '../../features/tasks/presentation/screens/tasks_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import 'app_bottom_navigation.dart';
import 'app_navigation_provider.dart';

/// Main scaffold with bottom navigation
/// Preserves state for each tab using IndexedStack
class MainScaffold extends ConsumerWidget {
  const MainScaffold({super.key});

  static final List<Widget> _screens = [
    const HomeScreen(),
    const ProjectsScreen(),
    const ChatScreen(),
    const TasksScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navigationState = ref.watch(navigationProvider);

    return Scaffold(
      body: IndexedStack(
        index: navigationState.currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: const AppBottomNavigation(),
    );
  }
}
