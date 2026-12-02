import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/features/onboarding/presentation/onboarding_screen.dart';

void main() {
  Future<void> pumpOnboarding(WidgetTester tester) async {
    final router = GoRouter(
      initialLocation: AppRoutes.onboarding,
      routes: [
        GoRoute(
          path: AppRoutes.onboarding,
          builder: (_, _) => const OnboardingScreen(),
        ),
        GoRoute(
          path: AppRoutes.signup,
          builder: (_, _) => const Scaffold(body: Text('signup-route')),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (_, _) => const Scaffold(body: Text('login-route')),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the first slide and swipes to the next', (tester) async {
    await pumpOnboarding(tester);
    expect(find.text('Not just\nlocally, it’s\nworldwide'), findsOneWidget);

    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
    await tester.pumpAndSettle();

    expect(find.text('Custom\ncards, spend\nwith no limits'), findsOneWidget);
  });

  testWidgets('Get started opens signup', (tester) async {
    await pumpOnboarding(tester);
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.text('signup-route'), findsOneWidget);
  });

  testWidgets('Login opens login', (tester) async {
    await pumpOnboarding(tester);
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('login-route'), findsOneWidget);
  });
}
