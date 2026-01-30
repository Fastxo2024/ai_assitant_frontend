import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';

/// Mock task repository implementation
class TaskRepositoryImpl implements TaskRepository {
  final List<Task> _mockTasks = [
    Task(
      id: '1',
      title: 'Review machine learning paper',
      time: DateTime.now().add(const Duration(hours: 2)),
      isCompleted: false,
    ),
    Task(
      id: '2',
      title: 'Complete Spanish homework',
      time: DateTime.now().add(const Duration(hours: 5)),
      isCompleted: false,
    ),
    Task(
      id: '3',
      title: 'Team meeting preparation',
      time: DateTime.now().add(const Duration(hours: 3)),
      isCompleted: false,
    ),
  ];

  @override
  Future<List<Task>> getTodayTasks() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _mockTasks.take(3).toList();
  }

  @override
  Future<void> toggleTaskCompletion(String taskId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _mockTasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      _mockTasks[index] = _mockTasks[index].copyWith(
        isCompleted: !_mockTasks[index].isCompleted,
      );
    }
  }
}
