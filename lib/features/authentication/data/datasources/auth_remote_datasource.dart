import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

/// Remote data source for authentication operations
abstract class AuthRemoteDataSource {
  Future<AuthResponse> login(String email, String password);
  Future<AuthResponse> register(String email, String password, String name);
  Future<void> logout();
  Future<UserModel> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<AuthResponse> login(String email, String password) async {
    final response = await apiClient.post(
      ApiConstants.login,
      body: {
        'email': email,
        'password': password,
      },
    );

    // GO backend returns token and user directly
    return AuthResponse(
      accessToken: response['token'] ?? '',
      refreshToken: '', // GO backend may not return refresh token initially
      user: UserModel.fromJson(response['user'] ?? {}),
    );
  }

  @override
  Future<AuthResponse> register(
    String email,
    String password,
    String name,
  ) async {
    await apiClient.post(
      ApiConstants.users,
      body: {
        'name': name,
        'email': email,
        'password': password,
      },
    );

    // After registration, the backend returns user data
    // We need to login to get the token
    return await login(email, password);
  }

  @override
  Future<void> logout() async {
    // Logout is handled locally by clearing tokens
    // No backend endpoint needed for now
  }

  @override
  Future<UserModel> getCurrentUser() async {
    // TODO: Implement when backend provides user profile endpoint
    throw UnimplementedError('Get current user not implemented yet');
  }
}

/// Authentication response from GO backend
class AuthResponse {
  final String accessToken;
  final String refreshToken;
  final UserModel user;

  AuthResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });
}
