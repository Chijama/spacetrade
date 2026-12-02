import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/core/widgets/password_field.dart';

Future<GlobalKey<FormState>> _pump(WidgetTester tester, Widget field) async {
  final formKey = GlobalKey<FormState>();
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Form(key: formKey, child: field)),
    ),
  );
  return formKey;
}

bool _isObscured(WidgetTester tester) =>
    tester.widget<EditableText>(find.byType(EditableText)).obscureText;

void main() {
  testWidgets('is obscured by default and the eye toggles it', (tester) async {
    await _pump(tester, const PasswordField());

    expect(find.text('Password'), findsOneWidget);
    expect(_isObscured(tester), isTrue);

    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(_isObscured(tester), isFalse);

    await tester.tap(find.byTooltip('Hide password'));
    await tester.pump();
    expect(_isObscured(tester), isTrue);
  });

  testWidgets('shows the default error when empty', (tester) async {
    final formKey = await _pump(tester, const PasswordField());

    formKey.currentState!.validate();
    await tester.pump();

    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('label and validator can be overridden', (tester) async {
    final formKey = await _pump(
      tester,
      PasswordField(
        label: 'Confirm password',
        validator: (_) => 'Passwords do not match',
      ),
    );

    formKey.currentState!.validate();
    await tester.pump();

    expect(find.text('Confirm password'), findsOneWidget);
    expect(find.text('Passwords do not match'), findsOneWidget);
  });
}
