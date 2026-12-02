import 'package:intl/intl.dart';

final NumberFormat _currency = NumberFormat.currency(
  locale: 'en_US',
  symbol: r'$',
);

/// Formats an amount in minor units for display: 12345 becomes $123.45.
String formatMinor(int amountMinor) => _currency.format(amountMinor / 100);
