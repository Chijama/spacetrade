import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/router/sheet_page.dart';
import 'package:spacetrade/app/router/transitions.dart';
import 'package:spacetrade/app/shell/home_shell.dart';
import 'package:spacetrade/features/auth/presentation/auth_session.dart';
import 'package:spacetrade/features/auth/presentation/login_screen.dart';
import 'package:spacetrade/features/auth/presentation/signup_screen.dart';
import 'package:spacetrade/features/onboarding/presentation/onboarding_screen.dart';
import 'package:spacetrade/features/onboarding/presentation/splash_screen.dart';
import 'package:spacetrade/features/transfer/presentation/amount_screen.dart';
import 'package:spacetrade/features/transfer/presentation/beneficiaries_screen.dart';
import 'package:spacetrade/features/transfer/presentation/pin_screen.dart';
import 'package:spacetrade/features/transfer/presentation/recipient_form_screen.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_result_screen.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_submit_notifier.dart';

/// Routes that need a signed-in user, including everything under them
/// (e.g. /send/amount).
const _protectedRoutes = {AppRoutes.dashboard, AppRoutes.send};

bool _isProtected(String location) => _protectedRoutes.any(
      (route) => location == route || location.startsWith('$route/'),
    );

/// Sends a signed-out user who tries to open a protected route to login.
/// Returns null to let navigation through. Pure, so it's unit-tested
/// without building a router.
String? authRedirect({required bool signedIn, required String location}) {
  if (!signedIn && _isProtected(location)) return AppRoutes.login;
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
      GoRoute(
        path: AppRoutes.send,
        pageBuilder: (_, state) => _slide(state, const BeneficiariesScreen()),
      ),
      GoRoute(
        path: AppRoutes.sendRecipient,
        pageBuilder: (_, state) => _slide(
          state,
          RecipientFormScreen(
            initialTapTag: state.uri.queryParameters['tag'],
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.sendAmount,
        // A transfer can't continue without a looked-up recipient (e.g.
        // after a restart or a deep link), so go back to the start.
        redirect: (_, _) =>
            ref.read(transferFlowProvider) == null ? AppRoutes.send : null,
        pageBuilder: (_, state) =>
            SheetPage<void>(key: state.pageKey, child: const AmountScreen()),
      ),
      GoRoute(
        path: AppRoutes.sendPin,
        // Needs a confirmed amount, not just a recipient.
        redirect: (_, _) => ref.read(transferFlowProvider)?.request == null
            ? AppRoutes.send
            : null,
        pageBuilder: (_, state) =>
            SheetPage<void>(key: state.pageKey, child: const PinScreen()),
      ),
      GoRoute(
        path: AppRoutes.sendResult,
        // Only meaningful right after a submission finished.
        redirect: (_, _) => switch (ref.read(transferSubmitProvider)) {
          SubmitSucceeded() || SubmitFailed() => null,
          _ => AppRoutes.dashboard,
        },
        pageBuilder: (_, state) => _fade(state, const TransferResultScreen()),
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
