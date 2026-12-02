import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';

const _eunice = Recipient(tapTag: 'eunice', fullName: 'Eunice Okafor');

ProviderContainer _container() {
  var next = 0;
  final container = ProviderContainer(
    overrides: [
      idempotencyKeyFactoryProvider.overrideWithValue(() => 'key-${++next}'),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('start keeps the recipient and a trimmed note; blank note is null', () {
    final container = _container();
    final flow = container.read(transferFlowProvider.notifier);

    flow.start(_eunice, note: '  Lunch  ');
    expect(container.read(transferFlowProvider)!.note, 'Lunch');

    flow.start(_eunice, note: '   ');
    expect(container.read(transferFlowProvider)!.note, isNull);
  });

  test('setAmount builds the request with a new idempotency key', () {
    final container = _container();
    final flow = container.read(transferFlowProvider.notifier)
      ..start(_eunice, note: 'Lunch')
      ..setAmount(500000, Currency.ngn);

    final request = container.read(transferFlowProvider)!.request!;
    expect(request.idempotencyKey, 'key-1');
    expect(request.recipient, _eunice);
    expect(request.amountMinor, 500000);
    expect(request.currency, Currency.ngn);
    expect(request.note, 'Lunch');

    // Same amount again (e.g. reopening the confirm sheet): same key.
    flow.setAmount(500000, Currency.ngn);
    expect(
      container.read(transferFlowProvider)!.request!.idempotencyKey,
      'key-1',
    );
  });

  test('a different amount is a different transfer with a new key', () {
    final container = _container();
    container.read(transferFlowProvider.notifier)
      ..start(_eunice)
      ..setAmount(500000, Currency.ngn)
      ..setAmount(600000, Currency.ngn);

    final request = container.read(transferFlowProvider)!.request!;
    expect(request.idempotencyKey, 'key-2');
    expect(request.amountMinor, 600000);
  });

  test('setAmount without a started transfer does nothing', () {
    final container = _container();
    container.read(transferFlowProvider.notifier).setAmount(100, Currency.ngn);
    expect(container.read(transferFlowProvider), isNull);
  });
}
