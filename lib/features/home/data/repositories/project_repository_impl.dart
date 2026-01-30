import '../../domain/entities/project.dart';
import '../../domain/repositories/project_repository.dart';

/// Mock project repository implementation
class ProjectRepositoryImpl implements ProjectRepository {
  final List<Project> _mockProjects = [
    Project(
      id: '1',
      name: 'Machine Learning Research',
      description: 'Deep learning models and datasets',
      fileCount: 24,
      lastUpdated: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Project(
      id: '2',
      name: 'Mobile App Development',
      description: 'Flutter cross-platform app',
      fileCount: 18,
      lastUpdated: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Project(
      id: '3',
      name: 'Spanish Literature Study',
      description: 'Notes and analysis of classic works',
      fileCount: 12,
      lastUpdated: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  @override
  Future<List<Project>> getProjects() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockProjects;
  }

  @override
  Future<void> toggleFavorite(String projectId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // Mock implementation - would update favorite status
  }
}
