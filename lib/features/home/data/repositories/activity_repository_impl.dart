import '../../domain/entities/activity.dart';
import '../../domain/repositories/activity_repository.dart';

/// Mock activity repository implementation
class ActivityRepositoryImpl implements ActivityRepository {
  final List<Activity> _mockActivities = [
    Activity(
      id: '1',
      title: 'Started conversation about neural networks',
      type: ActivityType.conversation,
      projectName: 'Machine Learning Research',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    Activity(
      id: '2',
      title: 'Uploaded research_paper.pdf',
      type: ActivityType.fileUpload,
      projectName: 'Machine Learning Research',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    Activity(
      id: '3',
      title: 'Created new project',
      type: ActivityType.projectCreated,
      projectName: 'Spanish Literature Study',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Activity(
      id: '4',
      title: 'Completed task: Review code changes',
      type: ActivityType.taskCompleted,
      projectName: 'Mobile App Development',
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    ),
  ];

  @override
  Future<List<Activity>> getRecentActivities({int limit = 5}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockActivities.take(limit).toList();
  }
}
