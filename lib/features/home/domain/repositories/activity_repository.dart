import '../entities/activity.dart';

/// Activity repository interface
abstract class ActivityRepository {
  /// Get recent activities
  Future<List<Activity>> getRecentActivities({int limit = 5});
}
