/// Base exception class for all custom exceptions
abstract class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, [this.code]);

  @override
  String toString() => message;
}

/// Exception thrown when server returns an error
class ServerException extends AppException {
  ServerException(super.message, [super.code]);
}

/// Exception thrown when there's no internet connection
class NetworkException extends AppException {
  NetworkException([super.message = 'No internet connection']);
}

/// Exception thrown when authentication fails
class AuthenticationException extends AppException {
  AuthenticationException([String message = 'Authentication failed', String? code])
      : super(message, code);
}

/// Exception thrown when cache operations fail
class CacheException extends AppException {
  CacheException([super.message = 'Cache operation failed']);
}

/// Exception thrown when data validation fails
class ValidationException extends AppException {
  ValidationException(super.message);
}
