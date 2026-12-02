import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/core/utils/currency.dart';

/// The wallet currency the dashboard shows. Persisted across restarts.
final selectedCurrencyProvider =
    NotifierProvider<SelectedCurrencyNotifier, Currency>(
  SelectedCurrencyNotifier.new,
);

class SelectedCurrencyNotifier extends Notifier<Currency> {
  static const storageKey = 'selected_currency';

  @override
  Currency build() {
    final saved = ref.read(sharedPreferencesProvider).getString(storageKey);
    return Currency.values.asNameMap()[saved] ?? Currency.ngn;
  }

  Future<void> select(Currency currency) async {
    state = currency;
    await ref
        .read(sharedPreferencesProvider)
        .setString(storageKey, currency.name);
  }
}

/// Whether the balance is shown or masked. Resets on restart on purpose:
/// the safe default is visible-until-hidden for now; a biometric/PIN gate
/// comes with the security feature.
final balanceVisibleProvider =
    NotifierProvider<BalanceVisibleNotifier, bool>(BalanceVisibleNotifier.new);

class BalanceVisibleNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  void toggle() => state = !state;
}
