import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/transfer/domain/amount_input.dart';
import 'package:spacetrade/features/transfer/domain/fee_policy.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';

void main() {
  group('normalizeTapTag', () {
    test('trims, drops @ and lowercases', () {
      expect(normalizeTapTag('  @JohnDoe '), 'johndoe');
      expect(normalizeTapTag('eunice'), 'eunice');
      expect(normalizeTapTag(''), '');
    });
  });

  group('matchesQuery', () {
    const eunice = Recipient(tapTag: 'eunice', fullName: 'Eunice Okafor');

    test('matches name or TapTag, any case, @ optional', () {
      expect(matchesQuery(eunice, 'okaf'), isTrue);
      expect(matchesQuery(eunice, '@EUN'), isTrue);
      expect(matchesQuery(eunice, 'rafiu'), isFalse);
    });

    test('an empty query matches', () {
      expect(matchesQuery(eunice, '  '), isTrue);
    });
  });

  group('transferFeeFor', () {
    test('is 1% of the amount, rounded', () {
      expect(transferFeeFor(10000), 100); // 100.00 -> 1.00
      expect(transferFeeFor(150), 2); // 1.50 -> 0.015, rounds to 0.02
    });

    test('is capped at 10.00', () {
      expect(transferFeeFor(500000000), maxTransferFeeMinor);
    });

    test('is zero for no amount', () {
      expect(transferFeeFor(0), 0);
      expect(transferFeeFor(-100), 0);
    });
  });

  group('amount input', () {
    test('builds whole units from digits and ignores a leading zero', () {
      var input = '';
      for (final d in ['0', '5', '0', '0']) {
        input = appendAmountDigit(input, d);
      }
      expect(input, '500');
      expect(amountInputToMinor(input), 50000);
    });

    test('stops at the max digits and backspaces', () {
      var input = '123456789';
      input = appendAmountDigit(input, '1');
      expect(input, '123456789');
      expect(removeAmountDigit(input), '12345678');
      expect(removeAmountDigit(''), '');
      expect(amountInputToMinor(''), 0);
    });
  });

  group('validateAmount', () {
    test('rejects empty or zero', () {
      expect(
        validateAmount(amountMinor: 0, feeMinor: 0, balanceMinor: 100),
        AmountError.required,
      );
    });

    test('rejects amount plus fee above the balance', () {
      expect(
        validateAmount(amountMinor: 10000, feeMinor: 100, balanceMinor: 10050),
        AmountError.insufficientBalance,
      );
    });

    test('accepts amount plus fee equal to the balance', () {
      expect(
        validateAmount(amountMinor: 10000, feeMinor: 100, balanceMinor: 10100),
        isNull,
      );
    });
  });
}
