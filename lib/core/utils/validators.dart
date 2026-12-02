import 'package:email_validator/email_validator.dart';

/// Form validators. Each returns an error message to show, or null if valid.
/// Shaped to plug straight into `TextFormField.validator`.

String? validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (email.isEmpty) return 'Email is required';
  if (!EmailValidator.validate(email)) return 'Enter a valid email';
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'Password is required';
  return null;
}
