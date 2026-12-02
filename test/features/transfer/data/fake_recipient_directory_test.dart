import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/transfer/data/fake_recipient_directory.dart';

void main() {
  final directory = FakeRecipientDirectory(
    lookupLatency: Duration.zero,
    listLatency: Duration.zero,
  );

  test('has ten users plus the frozen account', () {
    expect(FakeRecipientDirectory.recipients, hasLength(11));
  });

  test('lookup finds a user with any case and an optional @', () async {
    expect((await directory.lookup('@Eunice'))?.fullName, 'Eunice Okafor');
    expect((await directory.lookup('johndoe'))?.handle, '@johndoe');
  });

  test('lookup returns null for an unknown TapTag', () async {
    expect(await directory.lookup('@nobody'), isNull);
  });

  test('beneficiaries returns everyone, including @frozen', () async {
    final list = await directory.beneficiaries();
    expect(list, hasLength(11));
    expect(
      list.map((r) => r.tapTag),
      contains(FakeRecipientDirectory.frozenTapTag),
    );
  });
}
