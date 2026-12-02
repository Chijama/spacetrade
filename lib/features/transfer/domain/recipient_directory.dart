import 'package:spacetrade/features/transfer/domain/recipient.dart';

/// Finds TapPay users.
abstract interface class RecipientDirectory {
  /// The user with exactly this TapTag ('@' optional, any case), or null.
  Future<Recipient?> lookup(String tapTag);

  /// Users whose name or TapTag contains [query]. An empty query returns all.
  Future<List<Recipient>> search(String query);
}
