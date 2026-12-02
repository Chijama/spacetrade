import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';

void main() {
  test('formats minor units with the currency symbol and separators', () {
    expect(formatMinor(600000000, Currency.ngn), '₦6,000,000.00');
    expect(formatMinor(1250000, Currency.usd), r'$12,500.00');
  });

  test('keeps the cents', () {
    expect(formatMinor(5, Currency.gbp), '£0.05');
  });

  test('formats negative amounts', () {
    expect(formatMinor(-2000, Currency.eur), '-€20.00');
  });
}
