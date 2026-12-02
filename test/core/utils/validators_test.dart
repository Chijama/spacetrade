import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/core/utils/validators.dart';

void main() {
  group('validateEmail', () {
    test('rejects empty and whitespace-only input', () {
      expect(validateEmail(null), 'Email is required');
      expect(validateEmail(''), 'Email is required');
      expect(validateEmail('   '), 'Email is required');
    });

    test('rejects malformed emails', () {
      expect(validateEmail('jimmy'), 'Enter a valid email');
      expect(validateEmail('jimmy@'), 'Enter a valid email');
      expect(validateEmail('jimmy@tappay'), 'Enter a valid email');
    });

    test('accepts a valid email, ignoring surrounding spaces', () {
      expect(validateEmail('jimmy@tappay.app'), isNull);
      expect(validateEmail('  jimmy@tappay.app  '), isNull);
    });
  });

  group('validatePassword', () {
    test('rejects empty input', () {
      expect(validatePassword(null), 'Password is required');
      expect(validatePassword(''), 'Password is required');
    });

    test('accepts any non-empty password', () {
      expect(validatePassword('x'), isNull);
    });
  });
}
