import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/presentation/selected_currency_notifier.dart';

Future<(ProviderContainer, SharedPreferences)> _setUp(
  Map<String, Object> saved,
) async {
  SharedPreferences.setMockInitialValues(saved);
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  return (container, prefs);
}

void main() {
  test('defaults to NGN when nothing is saved', () async {
    final (container, _) = await _setUp({});
    expect(container.read(selectedCurrencyProvider), Currency.ngn);
  });

  test('restores the saved currency', () async {
    final (container, _) =
        await _setUp({SelectedCurrencyNotifier.storageKey: 'gbp'});
    expect(container.read(selectedCurrencyProvider), Currency.gbp);
  });

  test('falls back to NGN for an unknown saved value', () async {
    final (container, _) =
        await _setUp({SelectedCurrencyNotifier.storageKey: 'xyz'});
    expect(container.read(selectedCurrencyProvider), Currency.ngn);
  });

  test('select updates state and persists', () async {
    final (container, prefs) = await _setUp({});

    await container
        .read(selectedCurrencyProvider.notifier)
        .select(Currency.kes);

    expect(container.read(selectedCurrencyProvider), Currency.kes);
    expect(prefs.getString(SelectedCurrencyNotifier.storageKey), 'kes');
  });

  test('balance visibility toggles', () async {
    final (container, _) = await _setUp({});
    expect(container.read(balanceVisibleProvider), isTrue);

    container.read(balanceVisibleProvider.notifier).toggle();

    expect(container.read(balanceVisibleProvider), isFalse);
  });
}
