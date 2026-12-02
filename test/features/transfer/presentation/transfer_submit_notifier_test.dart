import 'dart:math' show Random;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';
import 'package:spacetrade/features/transfer/data/fake_recipient_directory.dart';
import 'package:spacetrade/features/transfer/data/fake_transfer_repository.dart';
import 'package:spacetrade/features/transfer/data/transfer_providers.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';
import 'package:spacetrade/features/transfer/domain/transfer.dart';
import 'package:spacetrade/features/transfer/domain/transfer_repository.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_submit_notifier.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

class _RecordingWidgetSync implements WidgetSyncService {
  final List<Wallet> synced = [];

  @override
  Future<void> sync(Wallet wallet) async => synced.add(wallet);
}

/// Counts calls that reach the service.
class _CountingTransfers implements TransferRepository {
  _CountingTransfers(this._inner);

  final TransferRepository _inner;
  int calls = 0;

  @override
  Future<TransferResult> send(TransferRequest request, {required String pin}) {
    calls++;
    return _inner.send(request, pin: pin);
  }
}

const _eunice = Recipient(tapTag: 'eunice', fullName: 'Eunice Okafor');
const _frozen = Recipient(
  tapTag: FakeRecipientDirectory.frozenTapTag,
  fullName: 'Frozen Account',
);
const _ngnBalance = 600000000;

Future<(ProviderContainer, _CountingTransfers, _RecordingWidgetSync)> _setUp({
  Recipient recipient = _eunice,
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final accounts = FakeAccountRepository(latency: Duration.zero);
  final transfers = _CountingTransfers(
    FakeTransferRepository(
      accounts: accounts,
      latency: const Duration(milliseconds: 10),
      random: Random(1),
    ),
  );
  final widgetSync = _RecordingWidgetSync();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      accountRepositoryProvider.overrideWithValue(accounts),
      transferRepositoryProvider.overrideWithValue(transfers),
      widgetSyncServiceProvider.overrideWithValue(widgetSync),
    ],
  );
  addTearDown(container.dispose);
  container.listen(transferSubmitProvider, (_, _) {});

  // Dashboard loaded, transfer of ₦5,000.00 confirmed.
  container.read(dashboardProvider);
  await pumpEventQueue();
  container.read(transferFlowProvider.notifier)
    ..start(recipient, note: 'Lunch')
    ..setAmount(500000, Currency.ngn);
  return (container, transfers, widgetSync);
}

int _ngn(ProviderContainer container) =>
    (container.read(dashboardProvider) as DashboardSuccess)
        .summary
        .walletFor(Currency.ngn)
        .balanceMinor;

void main() {
  test('correct PIN succeeds and updates balance, history and widget',
      () async {
    final (container, _, widgetSync) = await _setUp();

    await container
        .read(transferSubmitProvider.notifier)
        .submit(FakeTransferRepository.mockPin);

    final state = container.read(transferSubmitProvider);
    expect(state, isA<SubmitSucceeded>());
    final receipt = (state as SubmitSucceeded).receipt;

    // ₦5,000.00 + ₦10.00 fee.
    expect(_ngn(container), _ngnBalance - 501000);
    final history = (container.read(dashboardProvider) as DashboardSuccess)
        .summary
        .walletFor(Currency.ngn)
        .transactions;
    expect(history.first.id, receipt.reference);
    expect(widgetSync.synced.last.balanceMinor, _ngnBalance - 501000);
  });

  test('wrong PIN is reported and moves no money', () async {
    final (container, _, _) = await _setUp();

    await container.read(transferSubmitProvider.notifier).submit('0000');

    expect(container.read(transferSubmitProvider), isA<SubmitIncorrectPin>());
    expect(_ngn(container), _ngnBalance);
  });

  test('a refused recipient fails with a reason and moves no money',
      () async {
    final (container, _, _) = await _setUp(recipient: _frozen);

    await container
        .read(transferSubmitProvider.notifier)
        .submit(FakeTransferRepository.mockPin);

    final state = container.read(transferSubmitProvider);
    expect((state as SubmitFailed).message, contains('@frozen'));
    expect(_ngn(container), _ngnBalance);
  });

  test('repeated submits while in flight reach the service once', () async {
    final (container, transfers, _) = await _setUp();
    final notifier = container.read(transferSubmitProvider.notifier);

    await Future.wait([
      notifier.submit(FakeTransferRepository.mockPin),
      notifier.submit(FakeTransferRepository.mockPin),
      notifier.submit(FakeTransferRepository.mockPin),
    ]);

    expect(transfers.calls, 1);
    expect(_ngn(container), _ngnBalance - 501000);
  });

  test('a new amount resets the submit state', () async {
    final (container, _, _) = await _setUp();
    await container.read(transferSubmitProvider.notifier).submit('0000');
    expect(container.read(transferSubmitProvider), isA<SubmitIncorrectPin>());

    container.read(transferFlowProvider.notifier).setAmount(1000, Currency.ngn);

    expect(container.read(transferSubmitProvider), isA<SubmitIdle>());
  });
}
