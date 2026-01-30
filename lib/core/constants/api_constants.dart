/// API configuration constants for GO backend communication
class ApiConstants {
  ApiConstants._();

  // Base URL - Points to Digital Ocean backend
  static String get baseUrl {
    // Check if custom URL is provided via environment variable
    const envUrl = String.fromEnvironment('API_BASE_URL');
    if (envUrl.isNotEmpty) {
      return envUrl;
    }

    // Production backend on Digital Ocean
    return 'http://134.199.199.56:1323';
  }

  // Authentication endpoints
  static const String login = '/login';
  static const String users = '/users';

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
