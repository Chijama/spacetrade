import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/features/auth/data/auth_repository_provider.dart';
import 'package:spacetrade/features/auth/data/fake_auth_repository.dart';
import 'package:spacetrade/features/auth/presentation/login_screen.dart';

Future<void> _pump(WidgetTester tester) async {
  final router = GoRouter(
    initialLocation: AppRoutes.login,
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (_, _) => const Scaffold(body: Text('dashboard stub')),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (_, _) => const Scaffold(body: Text('signup stub')),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(latency: Duration.zero),
        ),
      ],
      child: MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    ),
  );
}

Finder get _emailInput => find.byType(TextFormField).first;
Finder get _passwordInput => find.byType(TextFormField).last;

void main() {
  testWidgets('shows the design copy', (tester) async {
    await _pump(tester);

    expect(find.text('Welcome back!'), findsOneWidget);
    expect(find.text('Log into your account'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });

  testWidgets('Next with empty fields shows both validation errors', (
    tester,
  ) async {
    await _pump(tester);

    await tester.tap(find.text('Next'));
    await tester.pump();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('wrong credentials show the error and stay on login', (
    tester,
  ) async {
    await _pump(tester);

    await tester.enterText(_emailInput, FakeAuthRepository.demoEmail);
    await tester.enterText(_passwordInput, 'wrong');
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Incorrect email or password'), findsOneWidget);
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('correct credentials open the dashboard', (tester) async {
    await _pump(tester);

    await tester.enterText(_emailInput, FakeAuthRepository.demoEmail);
    await tester.enterText(_passwordInput, FakeAuthRepository.demoPassword);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('dashboard stub'), findsOneWidget);
  });

  testWidgets('Sign Up opens signup', (tester) async {
    await _pump(tester);

    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('signup stub'), findsOneWidget);
  });
}
