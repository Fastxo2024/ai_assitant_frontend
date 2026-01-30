import 'package:shared_preferences/shared_preferences.dart';

/// Local data source for authentication caching
/// Uses SharedPreferences for persistent storage
abstract class AuthLocalDataSource {
  Future<void> cacheTokens(String accessToken, String refreshToken);
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<void> clearTokens();
  Future<void> cacheUserId(String userId);
  Future<String?> getUserId();
  Future<bool> hasValidToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> cacheTokens(String accessToken, String refreshToken) async {
    await sharedPreferences.setString(_accessTokenKey, accessToken);
    if (refreshToken.isNotEmpty) {
      await sharedPreferences.setString(_refreshTokenKey, refreshToken);
    }
  }

  @override
  Future<String?> getAccessToken() async {
    return sharedPreferences.getString(_accessTokenKey);
  }

  @override
  Future<String?> getRefreshToken() async {
    return sharedPreferences.getString(_refreshTokenKey);
  }

  @override
  Future<void> clearTokens() async {
    await sharedPreferences.remove(_accessTokenKey);
    await sharedPreferences.remove(_refreshTokenKey);
    await sharedPreferences.remove(_userIdKey);
  }

  @override
  Future<void> cacheUserId(String userId) async {
    await sharedPreferences.setString(_userIdKey, userId);
  }

  @override
  Future<String?> getUserId() async {
    return sharedPreferences.getString(_userIdKey);
  }

  @override
  Future<bool> hasValidToken() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
