import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/sheet_page.dart';
import 'package:spacetrade/app/theme/app_theme.dart';

void main() {
  testWidgets('a SheetPage route opens as a bottom sheet over the page below',
      (tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('below')),
        ),
        GoRoute(
          path: '/sheet',
          pageBuilder: (_, state) => SheetPage<void>(
            key: state.pageKey,
            child: const Scaffold(body: Text('in-sheet')),
          ),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );

    router.push('/sheet');
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('in-sheet'), findsOneWidget);
    // The previous screen stays underneath, behind the scrim.
    expect(find.text('below'), findsOneWidget);

    router.pop();
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
  });
}
