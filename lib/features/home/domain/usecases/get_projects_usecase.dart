import '../entities/project.dart';
import '../repositories/project_repository.dart';

/// Use case to get user projects
class GetProjectsUseCase {
  final ProjectRepository repository;

  GetProjectsUseCase(this.repository);

  Future<List<Project>> call() async {
    return await repository.getProjects();
  }
}
