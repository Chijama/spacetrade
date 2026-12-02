import 'package:spacetrade/core/utils/currency.dart';

/// A single ledger entry.
///
/// [amountMinor] is in minor units of [currency] (12345 = 123.45). Negative
/// means money out, positive means money in.
final class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amountMinor,
    required this.currency,
    required this.createdAt,
    this.note,
  });

  /// Unique id. For transfers this is the reference shown on the receipt.
  final String id;
  final String title;
  final int amountMinor;
  final Currency currency;
  final DateTime createdAt;

  /// Optional description the sender typed.
  final String? note;

  @override
  bool operator ==(Object other) =>
      other is Transaction &&
      other.id == id &&
      other.title == title &&
      other.amountMinor == amountMinor &&
      other.currency == currency &&
      other.createdAt == createdAt &&
      other.note == note;

  @override
  int get hashCode =>
      Object.hash(id, title, amountMinor, currency, createdAt, note);
}
