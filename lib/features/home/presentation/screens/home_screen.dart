import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/navigation/app_navigation_provider.dart';
import '../../../authentication/presentation/providers/auth_provider.dart';
import '../providers/home_provider.dart';
import '../widgets/activity_item.dart';
import '../widgets/quick_action_button.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _isQuickActionsExpanded = false;
  final GlobalKey _quickActionsKey = GlobalKey();
  final GlobalKey _quickActionsContentKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Load home data on screen init
    Future.microtask(() => ref.read(homeProvider.notifier).loadHomeData());
  }

  void _toggleQuickActions() {
    setState(() {
      _isQuickActionsExpanded = !_isQuickActionsExpanded;
    });

    if (_isQuickActionsExpanded) {
      // Scroll to show the expanded content after animation completes
      Future.delayed(const Duration(milliseconds: 300), () {
        if (_quickActionsContentKey.currentContext != null) {
          Scrollable.ensureVisible(
            _quickActionsContentKey.currentContext!,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            alignment: 1.0, // Scroll to show the bottom of the content
          );
        }
      });
    }
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final homeState = ref.watch(homeProvider);
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive breakpoints
    final isDesktop = screenWidth > 1024;
    final isTablet = screenWidth > 600 && screenWidth <= 1024;
    final isMobile = screenWidth <= 600;

    final horizontalPadding = isDesktop ? 48.0 : (isTablet ? 32.0 : 16.0);

    return Scaffold(
      body: SafeArea(
        child: homeState.isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: () => ref.read(homeProvider.notifier).loadHomeData(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header - Greeting
                      _buildHeader(theme, authState.user?.name ?? 'User'),
                      const SizedBox(height: 32),

                      // Summary Cards
                      _buildSummaryCards(
                        theme,
                        homeState,
                        isDesktop,
                        isTablet,
                        isMobile,
                      ),
                      const SizedBox(height: 32),

                      // Recent Activity
                      _buildActivitiesSection(theme, homeState),
                      const SizedBox(height: 32),

                      // Quick Actions (Accordion)
                      _buildQuickActionsSection(theme),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, String userName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${_getGreeting()}, $userName',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'What would you like to work on?',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCards(
    ThemeData theme,
    HomeState homeState,
    bool isDesktop,
    bool isTablet,
    bool isMobile,
  ) {
    if (isMobile) {
      // Stack cards vertically on mobile
      return Column(
        children: [
          _buildProjectsSummaryCard(theme, homeState),
          const SizedBox(height: 16),
          _buildConversationsSummaryCard(theme),
          const SizedBox(height: 16),
          _buildTasksSummaryCard(theme, homeState),
        ],
      );
    } else {
      // Display cards in a row on tablet/desktop
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _buildProjectsSummaryCard(theme, homeState)),
          const SizedBox(width: 16),
          Expanded(child: _buildConversationsSummaryCard(theme)),
          const SizedBox(width: 16),
          Expanded(child: _buildTasksSummaryCard(theme, homeState)),
        ],
      );
    }
  }

  Widget _buildProjectsSummaryCard(ThemeData theme, HomeState homeState) {
    final projectCount = homeState.projects.length;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.dividerColor.withValues(alpha: 0.1), width: 1),
      ),
      child: InkWell(
        onTap: () {
          // Navigate to Projects screen (index 1)
          ref.read(navigationProvider.notifier).setIndex(1);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.folder_outlined,
                  color: theme.primaryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Projects',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      projectCount == 1 ? '$projectCount project' : '$projectCount projects',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConversationsSummaryCard(ThemeData theme) {
    // Placeholder for conversations - to be implemented
    const conversationCount = 0;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.dividerColor.withValues(alpha: 0.1), width: 1),
      ),
      child: InkWell(
        onTap: () {
          // Navigate to Chat screen (index 2)
          ref.read(navigationProvider.notifier).setIndex(2);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.chat_bubble_outline,
                  color: theme.primaryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recent Conversations',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      conversationCount == 1
                          ? '$conversationCount conversation'
                          : '$conversationCount conversations',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTasksSummaryCard(ThemeData theme, HomeState homeState) {
    final taskCount = homeState.tasks.length;
    final completedCount = homeState.tasks
        .where((task) => task.isCompleted)
        .length;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.dividerColor.withValues(alpha: 0.1), width: 1),
      ),
      child: InkWell(
        onTap: () {
          // Navigate to Tasks screen (index 3)
          ref.read(navigationProvider.notifier).setIndex(3);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.task_alt_outlined,
                  color: theme.primaryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tasks for Today',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      taskCount == 0
                          ? 'No tasks'
                          : '$completedCount of $taskCount completed',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionsSection(ThemeData theme) {
    return Column(
      key: _quickActionsKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: _toggleQuickActions,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Quick Actions',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                AnimatedRotation(
                  turns: _isQuickActionsExpanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              key: _quickActionsContentKey,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    QuickActionButton(
                      icon: Icons.chat_bubble_outline,
                      label: 'Start Chat',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Chat feature coming soon')),
                        );
                      },
                    ),
                    QuickActionButton(
                      icon: Icons.create_new_folder_outlined,
                      label: 'Create Project',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Create project feature coming soon')),
                        );
                      },
                    ),
                    QuickActionButton(
                      icon: Icons.add_task_outlined,
                      label: 'Add Task',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Add task feature coming soon')),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          crossFadeState: _isQuickActionsExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 200),
        ),
      ],
    );
  }

  Widget _buildActivitiesSection(ThemeData theme, HomeState homeState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activity',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        if (homeState.activities.isEmpty)
          _buildEmptyState(
            theme,
            Icons.history_outlined,
            'No recent activity',
            'Your activity will appear here',
            null,
            null,
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: homeState.activities.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final activity = homeState.activities[index];
              return ActivityItem(
                activity: activity,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Opening ${activity.title}')),
                  );
                },
              );
            },
          ),
      ],
    );
  }

  Widget _buildEmptyState(
    ThemeData theme,
    IconData icon,
    String title,
    String subtitle,
    String? buttonLabel,
    VoidCallback? onPressed,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Column(
          children: [
            Icon(
              icon,
              size: 64,
              color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.5),
              ),
              textAlign: TextAlign.center,
            ),
            if (buttonLabel != null && onPressed != null) ...[
              const SizedBox(height: 24),
              OutlinedButton(onPressed: onPressed, child: Text(buttonLabel)),
            ],
          ],
        ),
      ),
    );
  }
}
