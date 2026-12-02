import 'package:spacetrade/features/transfer/domain/recipient.dart';

/// Finds TapPay users.
abstract interface class RecipientDirectory {
  /// The user with exactly this TapTag ('@' optional, any case), or null.
  Future<Recipient?> lookup(String tapTag);

  /// The account's saved beneficiaries. A small list, fetched once and
  /// filtered on the device with [matchesQuery].
  Future<List<Recipient>> beneficiaries();
}
