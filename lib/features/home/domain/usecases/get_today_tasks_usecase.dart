import '../entities/task.dart';
import '../repositories/task_repository.dart';

/// Use case to get today's tasks
class GetTodayTasksUseCase {
  final TaskRepository repository;

  GetTodayTasksUseCase(this.repository);

  Future<List<Task>> call() async {
    return await repository.getTodayTasks();
  }
}
