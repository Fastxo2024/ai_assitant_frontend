import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Register use case - handles user registration
class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  /// Execute registration with provided details
  Future<Result<User>> call({
    required String name,
    required String email,
    required String password,
  }) async {
    return await repository.register(
      name: name,
      email: email,
      password: password,
    );
  }
}
