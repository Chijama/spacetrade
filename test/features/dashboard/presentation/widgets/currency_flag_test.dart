import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/currency_flag.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every currency has a flag bundled with the app', () async {
    for (final currency in Currency.values) {
      // Fails if the file is missing or its folder isn't in pubspec.yaml.
      final data = await rootBundle.load(flagAsset(currency));
      expect(data.lengthInBytes, greaterThan(0), reason: currency.code);
    }
  });

  test('flags are distinct per currency', () {
    final paths = Currency.values.map(flagAsset).toSet();
    expect(paths, hasLength(Currency.values.length));
  });
}
