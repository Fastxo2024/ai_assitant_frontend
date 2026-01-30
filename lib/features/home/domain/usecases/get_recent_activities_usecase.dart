import '../entities/activity.dart';
import '../repositories/activity_repository.dart';

/// Use case to get recent activities
class GetRecentActivitiesUseCase {
  final ActivityRepository repository;

  GetRecentActivitiesUseCase(this.repository);

  Future<List<Activity>> call({int limit = 5}) async {
    return await repository.getRecentActivities(limit: limit);
  }
}
