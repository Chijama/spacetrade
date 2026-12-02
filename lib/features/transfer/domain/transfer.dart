import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';

/// What the user asked to send.
///
/// [idempotencyKey] is created once per transfer flow. Sending the same key
/// again (double tap, retry after a timeout) never moves money twice.
final class TransferRequest {
  const TransferRequest({
    required this.idempotencyKey,
    required this.recipient,
    required this.amountMinor,
    required this.currency,
    this.note,
  });

  final String idempotencyKey;
  final Recipient recipient;
  final int amountMinor;
  final Currency currency;
  final String? note;
}

/// Proof of a completed transfer.
final class TransferReceipt {
  const TransferReceipt({
    required this.reference,
    required this.request,
    required this.feeMinor,
    required this.createdAt,
  });

  /// Human-readable reference, e.g. TP-20261202-7K3Q9X. Also the id of the
  /// transaction in the wallet history.
  final String reference;
  final TransferRequest request;
  final int feeMinor;
  final DateTime createdAt;

  int get totalMinor => request.amountMinor + feeMinor;
}

/// A completed transfer and the account as it is afterwards.
typedef TransferResult = ({TransferReceipt receipt, AccountSummary summary});
