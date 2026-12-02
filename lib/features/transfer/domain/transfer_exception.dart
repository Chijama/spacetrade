/// Why a transfer was refused. Sealed so the UI handles every case.
/// In every case no money moved.
sealed class TransferException implements Exception {
  const TransferException();
}

/// The PIN didn't match.
final class IncorrectPin extends TransferException {
  const IncorrectPin();
}

/// Amount plus fee is more than the wallet holds.
final class InsufficientFunds extends TransferException {
  const InsufficientFunds();
}

/// The recipient's account can't receive money right now.
final class RecipientUnavailable extends TransferException {
  const RecipientUnavailable();
}

/// The request itself is invalid (e.g. zero amount). The UI should prevent
/// this; the service checks again rather than trusting the client.
final class InvalidTransfer extends TransferException {
  const InvalidTransfer();
}
