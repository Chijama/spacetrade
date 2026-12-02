import 'dart:math' show Random;

import 'package:spacetrade/features/dashboard/domain/account_repository.dart';
import 'package:spacetrade/features/transfer/data/fake_recipient_directory.dart';
import 'package:spacetrade/features/transfer/domain/fee_policy.dart';
import 'package:spacetrade/features/transfer/domain/transfer.dart';
import 'package:spacetrade/features/transfer/domain/transfer_exception.dart';
import 'package:spacetrade/features/transfer/domain/transfer_repository.dart';

/// Stand-in for the payments backend. Checks the PIN and recipient, then
/// debits through the [AccountRepository] ledger, so the balance and history
/// change together.
///
/// Failures are deterministic for demos: wrong PIN, the @frozen recipient,
/// or not enough balance.
class FakeTransferRepository implements TransferRepository {
  FakeTransferRepository({
    required this._accounts,
    this.latency = const Duration(milliseconds: 500),
    Random? random,
    DateTime Function()? clock,
  })  : _random = random ?? Random(),
        _clock = clock ?? DateTime.now;

  /// The mock PIN that authorises transfers.
  static const mockPin = '1234';

  /// No 0/O or 1/I, so references are easy to read out.
  static const _referenceAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  final AccountRepository _accounts;
  final Duration latency;
  final Random _random;
  final DateTime Function() _clock;

  /// Idempotency store: the server's table of keys it has accepted. Holds
  /// the Future, not just the result, so a duplicate that arrives while the
  /// first is still in flight waits for it instead of debiting again.
  final Map<String, Future<TransferReceipt>> _receipts = {};

  @override
  Future<TransferResult> send(
    TransferRequest request, {
    required String pin,
  }) async {
    final key = request.idempotencyKey;
    final existing = _receipts[key];
    if (existing != null) {
      final receipt = await existing;
      return (receipt: receipt, summary: await _accounts.fetchSummary());
    }

    final attempt = _execute(request, pin);
    _receipts[key] = attempt.then((result) => result.receipt)
      // Errors are handled below; this stops a duplicate-less failure from
      // being reported as unhandled.
      ..ignore();
    try {
      return await attempt;
    } catch (_) {
      // Only completed transfers are remembered, so a retry with the same
      // key (e.g. after a wrong PIN) is processed normally.
      _receipts.remove(key);
      rethrow;
    }
  }

  Future<TransferResult> _execute(TransferRequest request, String pin) async {
    await Future<void>.delayed(latency);
    if (pin != mockPin) throw const IncorrectPin();
    if (request.amountMinor <= 0) throw const InvalidTransfer();
    if (request.recipient.tapTag == FakeRecipientDirectory.frozenTapTag) {
      throw const RecipientUnavailable();
    }

    final fee = transferFeeFor(request.amountMinor);
    final reference = _newReference();
    try {
      final summary = await _accounts.applyTransaction(
        currency: request.currency,
        amountMinor: -(request.amountMinor + fee),
        title: 'Transfer to ${request.recipient.fullName}',
        id: reference,
        note: request.note,
      );
      final receipt = TransferReceipt(
        reference: reference,
        request: request,
        feeMinor: fee,
        createdAt: _clock(),
      );
      return (receipt: receipt, summary: summary);
    } on InsufficientBalance {
      throw const InsufficientFunds();
    }
  }

  /// TP-yyyyMMdd-XXXXXX.
  String _newReference() {
    final now = _clock();
    String two(int n) => n.toString().padLeft(2, '0');
    final date = '${now.year}${two(now.month)}${two(now.day)}';
    final code = List.generate(
      6,
      (_) => _referenceAlphabet[_random.nextInt(_referenceAlphabet.length)],
    ).join();
    return 'TP-$date-$code';
  }
}
