import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../routes/route_names.dart';
import '../providers/auth_init_provider.dart';

/// Splash screen that checks authentication status on startup
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authInitState = ref.watch(authInitProvider);

    return authInitState.when(
      data: (state) {
        // Navigate based on authentication state
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            if (state == AuthInitState.authenticated) {
              Navigator.of(context).pushReplacementNamed(RouteNames.home);
            } else {
              Navigator.of(context).pushReplacementNamed(RouteNames.login);
            }
          }
        });

        return _buildSplashContent(context);
      },
      loading: () => _buildSplashContent(context),
      error: (error, stack) {
        // On error, go to login
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            Navigator.of(context).pushReplacementNamed(RouteNames.login);
          }
        });

        return _buildSplashContent(context);
      },
    );
  }

  Widget _buildSplashContent(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.assistant_outlined,
              size: 80,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              'Virtual Assistant',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 48),
            CircularProgressIndicator(
              color: theme.colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }
}
