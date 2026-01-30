import '../repositories/auth_repository.dart';

/// Logout use case - handles logout business logic
class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  /// Execute logout
  Future<Result<void>> call() async {
    return await repository.logout();
  }
}
