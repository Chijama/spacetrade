/// Pure helpers for the amount keypad. Input is whole currency units typed
/// as digits ("5000" = 5,000.00): the Figma keypad has no decimal key.
library;

/// Up to 999,999,999 units.
const maxAmountDigits = 9;

/// Adds a keypad digit. Ignores a leading zero and anything past
/// [maxAmountDigits].
String appendAmountDigit(String input, String digit) {
  if (input.isEmpty && digit == '0') return input;
  if (input.length >= maxAmountDigits) return input;
  return input + digit;
}

/// Removes the last digit.
String removeAmountDigit(String input) =>
    input.isEmpty ? input : input.substring(0, input.length - 1);

/// Whole-unit digits to minor units: "50" becomes 5000.
int amountInputToMinor(String input) =>
    input.isEmpty ? 0 : int.parse(input) * 100;

enum AmountError { required, insufficientBalance }

/// Null if the amount can be sent, otherwise why not.
AmountError? validateAmount({
  required int amountMinor,
  required int feeMinor,
  required int balanceMinor,
}) {
  if (amountMinor <= 0) return AmountError.required;
  if (amountMinor + feeMinor > balanceMinor) {
    return AmountError.insufficientBalance;
  }
  return null;
}
