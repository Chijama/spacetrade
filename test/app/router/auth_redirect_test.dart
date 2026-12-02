import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/app/router/app_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';

void main() {
  test('signed-out users are sent from the dashboard to login', () {
    expect(
      authRedirect(signedIn: false, location: AppRoutes.dashboard),
      AppRoutes.login,
    );
  });

  test('signed-out users are sent from any transfer screen to login', () {
    for (final route in [AppRoutes.send, AppRoutes.sendAmount]) {
      expect(authRedirect(signedIn: false, location: route), AppRoutes.login);
    }
  });

  test('signed-in users reach the dashboard', () {
    expect(authRedirect(signedIn: true, location: AppRoutes.dashboard), isNull);
  });

  test('public routes are open to signed-out users', () {
    for (final route in [
      AppRoutes.splash,
      AppRoutes.onboarding,
      AppRoutes.login,
      AppRoutes.signup,
    ]) {
      expect(authRedirect(signedIn: false, location: route), isNull);
    }
  });
}
