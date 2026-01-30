import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_provider.dart';

/// Authentication initialization state
enum AuthInitState {
  initial,
  checking,
  authenticated,
  unauthenticated,
}

/// Provider to check authentication status on app startup
final authInitProvider = FutureProvider<AuthInitState>((ref) async {
  final localDataSource = ref.watch(authLocalDataSourceProvider);

  // Check if user has a valid token
  final hasToken = await localDataSource.hasValidToken();

  if (hasToken) {
    // TODO: Optionally validate token with backend
    // For now, we just check if token exists
    return AuthInitState.authenticated;
  }

  return AuthInitState.unauthenticated;
});
