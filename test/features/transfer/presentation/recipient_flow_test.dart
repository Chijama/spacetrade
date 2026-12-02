import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/features/transfer/data/fake_recipient_directory.dart';
import 'package:spacetrade/features/transfer/data/transfer_providers.dart';
import 'package:spacetrade/features/transfer/presentation/beneficiaries_screen.dart';
import 'package:spacetrade/features/transfer/presentation/recipient_form_screen.dart';
import 'package:spacetrade/features/transfer/presentation/recipient_lookup_notifier.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';

Future<ProviderContainer> _pump(WidgetTester tester) async {
  final container = ProviderContainer(
    overrides: [
      recipientDirectoryProvider.overrideWithValue(
        FakeRecipientDirectory(
          lookupLatency: Duration.zero,
          listLatency: Duration.zero,
        ),
      ),
      lookupDebounceProvider.overrideWithValue(Duration.zero),
    ],
  );
  addTearDown(container.dispose);

  final router = GoRouter(
    initialLocation: AppRoutes.send,
    routes: [
      GoRoute(
        path: AppRoutes.send,
        builder: (_, _) => const BeneficiariesScreen(),
      ),
      GoRoute(
        path: AppRoutes.sendRecipient,
        builder: (_, state) => RecipientFormScreen(
          initialTapTag: state.uri.queryParameters['tag'],
        ),
      ),
      GoRoute(
        path: AppRoutes.sendAmount,
        builder: (_, _) => const Scaffold(body: Text('amount-route')),
      ),
    ],
  );

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('search filters the beneficiaries', (tester) async {
    await _pump(tester);
    expect(find.text('Eunice Okafor'), findsOneWidget);
    expect(find.text('Rafiu Bello'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'eun');
    await tester.pump();

    expect(find.text('Eunice Okafor'), findsOneWidget);
    expect(find.text('Rafiu Bello'), findsNothing);
  });

  testWidgets(
      'picking a beneficiary pre-fills and resolves the TapTag, then continues',
      (tester) async {
    final container = await _pump(tester);

    await tester.tap(find.text('Eunice Okafor'));
    await tester.pumpAndSettle();

    expect(find.text('@eunice'), findsOneWidget);
    expect(find.text('Eunice Okafor'), findsOneWidget); // account name line

    await tester.enterText(find.byType(TextField).last, 'Lunch');
    await tester.tap(find.text('Send money'));
    await tester.pumpAndSettle();

    expect(find.text('amount-route'), findsOneWidget);
    final draft = container.read(transferFlowProvider)!;
    expect(draft.recipient.tapTag, 'eunice');
    expect(draft.note, 'Lunch');
  });

  testWidgets('an unknown TapTag is reported and blocks continuing', (
    tester,
  ) async {
    await _pump(tester);
    await tester.tap(find.text('New account'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, '@nobody');
    await tester.pumpAndSettle();

    expect(find.text("Couldn't find @nobody"), findsOneWidget);
    expect(find.text('Invite'), findsOneWidget);

    await tester.tap(find.text('Send money'));
    await tester.pumpAndSettle();
    expect(find.text('amount-route'), findsNothing);
  });
}
