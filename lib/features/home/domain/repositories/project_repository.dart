import '../entities/project.dart';

/// Project repository interface
abstract class ProjectRepository {
  /// Get all user projects
  Future<List<Project>> getProjects();

  /// Toggle project favorite status
  Future<void> toggleFavorite(String projectId);
}
