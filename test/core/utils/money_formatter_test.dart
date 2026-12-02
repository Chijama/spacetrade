import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';

void main() {
  test('formats minor units as a dollar amount with separators', () {
    expect(formatMinor(1250000), r'$12,500.00');
  });

  test('keeps the cents', () {
    expect(formatMinor(5), r'$0.05');
  });

  test('formats negative amounts', () {
    expect(formatMinor(-2000), r'-$20.00');
  });
}
