import 'package:intl/intl.dart';
import 'package:spacetrade/core/utils/currency.dart';

/// One formatter per currency, built on first use.
final Map<Currency, NumberFormat> _formats = {};

/// Formats an amount in minor units for display: 12345 in NGN becomes
/// ₦123.45.
String formatMinor(int amountMinor, Currency currency) {
  final format = _formats.putIfAbsent(
    currency,
    () => NumberFormat.currency(locale: 'en_US', symbol: currency.symbol),
  );
  return format.format(amountMinor / 100);
}
