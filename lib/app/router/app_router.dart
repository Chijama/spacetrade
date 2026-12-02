import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/router/transitions.dart';
import 'package:spacetrade/features/auth/presentation/login_screen.dart';
import 'package:spacetrade/features/auth/presentation/signup_screen.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_screen.dart';
import 'package:spacetrade/features/onboarding/presentation/onboarding_screen.dart';
import 'package:spacetrade/features/onboarding/presentation/splash_screen.dart';

/// App-wide router. A provider so later steps can read auth state for redirects.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, _) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        pageBuilder: (_, state) => _fade(state, const OnboardingScreen()),
      ),
      GoRoute(
        path: AppRoutes.signup,
        pageBuilder: (_, state) => _slide(state, const SignupScreen()),
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (_, state) => _slide(state, const LoginScreen()),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        pageBuilder: (_, state) => _fade(state, const DashboardScreen()),
      ),
    ],
  );
});

Page<void> _slide(GoRouterState state, Widget child) => CustomTransitionPage(
  key: state.pageKey,
  child: child,
  transitionsBuilder: slideFromRightTransition,
);

Page<void> _fade(GoRouterState state, Widget child) => CustomTransitionPage(
  key: state.pageKey,
  child: child,
  transitionsBuilder: (_, animation, _, child) =>
      FadeTransition(opacity: animation, child: child),
);
