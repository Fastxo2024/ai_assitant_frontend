import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/activity_repository_impl.dart';
import '../../data/repositories/project_repository_impl.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/entities/activity.dart';
import '../../domain/entities/project.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/activity_repository.dart';
import '../../domain/repositories/project_repository.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/get_projects_usecase.dart';
import '../../domain/usecases/get_recent_activities_usecase.dart';
import '../../domain/usecases/get_today_tasks_usecase.dart';

/// Home state
class HomeState {
  final List<Project> projects;
  final List<Task> tasks;
  final List<Activity> activities;
  final bool isLoading;
  final String? error;

  HomeState({
    this.projects = const [],
    this.tasks = const [],
    this.activities = const [],
    this.isLoading = false,
    this.error,
  });

  HomeState copyWith({
    List<Project>? projects,
    List<Task>? tasks,
    List<Activity>? activities,
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      projects: projects ?? this.projects,
      tasks: tasks ?? this.tasks,
      activities: activities ?? this.activities,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Home state notifier
class HomeNotifier extends StateNotifier<HomeState> {
  final GetProjectsUseCase getProjectsUseCase;
  final GetTodayTasksUseCase getTodayTasksUseCase;
  final GetRecentActivitiesUseCase getRecentActivitiesUseCase;
  final TaskRepository taskRepository;

  HomeNotifier({
    required this.getProjectsUseCase,
    required this.getTodayTasksUseCase,
    required this.getRecentActivitiesUseCase,
    required this.taskRepository,
  }) : super(HomeState());

  /// Load all home data
  Future<void> loadHomeData() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final results = await Future.wait([
        getProjectsUseCase(),
        getTodayTasksUseCase(),
        getRecentActivitiesUseCase(),
      ]);

      state = HomeState(
        projects: results[0] as List<Project>,
        tasks: results[1] as List<Task>,
        activities: results[2] as List<Activity>,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load home data',
      );
    }
  }

  /// Toggle task completion
  Future<void> toggleTaskCompletion(String taskId) async {
    await taskRepository.toggleTaskCompletion(taskId);

    // Update local state
    final updatedTasks = state.tasks.map((task) {
      if (task.id == taskId) {
        return task.copyWith(isCompleted: !task.isCompleted);
      }
      return task;
    }).toList();

    state = state.copyWith(tasks: updatedTasks);
  }
}

// Repository providers
final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  return ProjectRepositoryImpl();
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepositoryImpl();
});

final activityRepositoryProvider = Provider<ActivityRepository>((ref) {
  return ActivityRepositoryImpl();
});

// Use case providers
final getProjectsUseCaseProvider = Provider<GetProjectsUseCase>((ref) {
  final repository = ref.watch(projectRepositoryProvider);
  return GetProjectsUseCase(repository);
});

final getTodayTasksUseCaseProvider = Provider<GetTodayTasksUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return GetTodayTasksUseCase(repository);
});

final getRecentActivitiesUseCaseProvider = Provider<GetRecentActivitiesUseCase>((ref) {
  final repository = ref.watch(activityRepositoryProvider);
  return GetRecentActivitiesUseCase(repository);
});

// Home state provider
final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  return HomeNotifier(
    getProjectsUseCase: ref.watch(getProjectsUseCaseProvider),
    getTodayTasksUseCase: ref.watch(getTodayTasksUseCaseProvider),
    getRecentActivitiesUseCase: ref.watch(getRecentActivitiesUseCaseProvider),
    taskRepository: ref.watch(taskRepositoryProvider),
  );
});
