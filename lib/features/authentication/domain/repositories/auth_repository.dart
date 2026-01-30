import '../../../../core/errors/failures.dart';
import '../entities/user.dart';

/// Authentication repository interface
abstract class AuthRepository {
  /// Login with email and password
  /// Returns User on success, Failure on error
  Future<Result<User>> login({
    required String email,
    required String password,
  });

  /// Register new user
  /// Returns User on success, Failure on error
  Future<Result<User>> register({
    required String name,
    required String email,
    required String password,
  });

  /// Logout current user
  Future<Result<void>> logout();

  /// Get currently logged in user
  Future<Result<User?>> getCurrentUser();
}

/// Result type for repository operations
class Result<T> {
  final T? data;
  final Failure? failure;

  Result.success(this.data) : failure = null;
  Result.failure(this.failure) : data = null;

  bool get isSuccess => failure == null;
  bool get isFailure => failure != null;
}
