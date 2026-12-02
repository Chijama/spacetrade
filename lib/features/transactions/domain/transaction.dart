/// A single ledger entry.
///
/// [amountMinor] is in minor units (12345 = 123.45). Negative means money
/// out, positive means money in.
final class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amountMinor,
    required this.createdAt,
  });

  final String id;
  final String title;
  final int amountMinor;
  final DateTime createdAt;

  @override
  bool operator ==(Object other) =>
      other is Transaction &&
      other.id == id &&
      other.title == title &&
      other.amountMinor == amountMinor &&
      other.createdAt == createdAt;

  @override
  int get hashCode => Object.hash(id, title, amountMinor, createdAt);
}
