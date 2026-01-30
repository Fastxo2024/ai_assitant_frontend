import '../entities/task.dart';

/// Task repository interface
abstract class TaskRepository {
  /// Get today's tasks
  Future<List<Task>> getTodayTasks();

  /// Toggle task completion status
  Future<void> toggleTaskCompletion(String taskId);
}
