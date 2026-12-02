import 'package:spacetrade/features/transfer/domain/transfer.dart';
import 'package:spacetrade/features/transfer/domain/transfer_exception.dart';

abstract interface class TransferRepository {
  /// Sends [request], authorised by [pin].
  ///
  /// Idempotent: a request with an already-completed idempotency key returns
  /// the original receipt and moves no money. Throws a [TransferException]
  /// if refused; failed attempts can be retried with the same key.
  Future<TransferResult> send(TransferRequest request, {required String pin});
}
