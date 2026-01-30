import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Login use case - handles login business logic
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  /// Execute login with provided credentials
  Future<Result<User>> call({
    required String email,
    required String password,
  }) async {
    return await repository.login(email: email, password: password);
  }
}
