import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/core/widgets/email_field.dart';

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

void main() {
  testWidgets('uses the email keyboard and rejects a malformed email', (
    tester,
  ) async {
    final formKey = await _pump(tester, const EmailField());

    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.keyboardType, TextInputType.emailAddress);

    await tester.enterText(find.byType(TextFormField), 'jimmy@');
    formKey.currentState!.validate();
    await tester.pump();

    expect(find.text('Enter a valid email'), findsOneWidget);
  });

  testWidgets('a custom validator replaces the default', (tester) async {
    final formKey = await _pump(
      tester,
      EmailField(validator: (_) => 'Email already registered'),
    );

    await tester.enterText(find.byType(TextFormField), 'jimmy@tappay.app');
    formKey.currentState!.validate();
    await tester.pump();

    expect(find.text('Email already registered'), findsOneWidget);
  });
}
