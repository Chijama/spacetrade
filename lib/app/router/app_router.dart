import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/router/transitions.dart';
import 'package:spacetrade/app/shell/home_shell.dart';
import 'package:spacetrade/features/auth/presentation/auth_session.dart';
import 'package:spacetrade/features/auth/presentation/login_screen.dart';
import 'package:spacetrade/features/auth/presentation/signup_screen.dart';
import 'package:spacetrade/features/onboarding/presentation/onboarding_screen.dart';
import 'package:spacetrade/features/onboarding/presentation/splash_screen.dart';

/// Routes that need a signed-in user.
const _protectedRoutes = {AppRoutes.dashboard};

/// Sends a signed-out user who tries to open a protected route to login.
/// Returns null to let navigation through. Pure, so it's unit-tested
/// without building a router.
String? authRedirect({required bool signedIn, required String location}) {
  if (!signedIn && _protectedRoutes.contains(location)) return AppRoutes.login;
  return null;
}

/// App-wide router.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    // Read at navigation time. Once logout exists, add a refreshListenable
    // so a sign-out on a protected screen redirects immediately.
    redirect: (_, state) => authRedirect(
      signedIn: ref.read(authSessionProvider) != null,
      location: state.matchedLocation,
    ),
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
        pageBuilder: (_, state) => _fade(state, const HomeShell()),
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
