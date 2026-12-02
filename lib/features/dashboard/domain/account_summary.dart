import 'package:collection/collection.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';

/// What the dashboard needs to know about the account right now.
final class AccountSummary {
  const AccountSummary({required this.displayName, required this.wallets});

  /// First name shown in the greeting.
  final String displayName;

  /// At most one wallet per currency.
  final List<Wallet> wallets;

  /// The wallet for [currency], or an empty one if the account has none.
  Wallet walletFor(Currency currency) =>
      wallets.firstWhereOrNull((w) => w.currency == currency) ??
      Wallet.empty(currency);

  @override
  bool operator ==(Object other) =>
      other is AccountSummary &&
      other.displayName == displayName &&
      const ListEquality<Wallet>().equals(other.wallets, wallets);

  @override
  int get hashCode => Object.hash(displayName, Object.hashAll(wallets));
}
