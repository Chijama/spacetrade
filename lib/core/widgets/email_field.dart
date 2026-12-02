import 'package:flutter/material.dart';
import 'package:spacetrade/core/utils/validators.dart';
import 'package:spacetrade/core/widgets/app_text_field.dart';

/// Email input with the app's email keyboard, autofill and validation.
/// Pass [validator] to replace the default [validateEmail].
class EmailField extends StatelessWidget {
  const EmailField({
    super.key,
    this.controller,
    this.focusNode,
    this.label = 'Email',
    this.hint = 'johndoe@example.com',
    this.validator = validateEmail,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
    this.enabled = true,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String label;
  final String hint;
  final FormFieldValidator<String>? validator;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,
      hint: hint,
      controller: controller,
      focusNode: focusNode,
      validator: validator,
      keyboardType: TextInputType.emailAddress,
      textInputAction: textInputAction,
      autofillHints: const [AutofillHints.email],
      onSubmitted: onSubmitted,
      enabled: enabled,
      autocorrect: false,
      enableSuggestions: false,
    );
  }
}
