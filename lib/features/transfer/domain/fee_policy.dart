import 'dart:math' show min;

/// Highest fee for one transfer: 10.00 in the wallet's currency.
const maxTransferFeeMinor = 1000;

/// Mock TapTag fee: 1% of the amount (rounded), capped at
/// [maxTransferFeeMinor]. Shared by the confirm screen and the service, so
/// what the user sees is what gets charged.
int transferFeeFor(int amountMinor) {
  if (amountMinor <= 0) return 0;
  return min((amountMinor + 50) ~/ 100, maxTransferFeeMinor);
}
