import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

/// Authentication repository implementation with real API integration
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  User? _currentUser;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Result<User>> login({
    required String email,
    required String password,
  }) async {
    try {
      final authResponse = await remoteDataSource.login(email, password);

      // Cache tokens locally
      await localDataSource.cacheTokens(
        authResponse.accessToken,
        authResponse.refreshToken,
      );

      // Cache user ID
      await localDataSource.cacheUserId(authResponse.user.id);

      // Convert model to entity
      _currentUser = authResponse.user.toEntity();

      return Result.success(_currentUser!);
    } on AuthenticationException catch (e) {
      return Result.failure(AuthenticationFailure(e.message));
    } on NetworkException catch (e) {
      return Result.failure(NetworkFailure(e.message));
    } catch (e) {
      return Result.failure(
        const AuthenticationFailure('Invalid email or password'),
      );
    }
  }

  @override
  Future<Result<User>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final authResponse = await remoteDataSource.register(email, password, name);

      // Cache tokens locally
      await localDataSource.cacheTokens(
        authResponse.accessToken,
        authResponse.refreshToken,
      );

      // Cache user ID
      await localDataSource.cacheUserId(authResponse.user.id);

      // Convert model to entity
      _currentUser = authResponse.user.toEntity();

      return Result.success(_currentUser!);
    } on ServerException catch (e) {
      return Result.failure(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Result.failure(NetworkFailure(e.message));
    } catch (e) {
      return Result.failure(
        const ServerFailure('Registration failed. Please try again.'),
      );
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await localDataSource.clearTokens();
      _currentUser = null;
      return Result.success(null);
    } catch (e) {
      return Result.failure(const CacheFailure('Logout failed'));
    }
  }

  @override
  Future<Result<User?>> getCurrentUser() async {
    return Result.success(_currentUser);
  }
}
