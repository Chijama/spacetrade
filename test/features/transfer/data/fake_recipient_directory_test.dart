import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/transfer/data/fake_recipient_directory.dart';

void main() {
  final directory = FakeRecipientDirectory(
    lookupLatency: Duration.zero,
    searchLatency: Duration.zero,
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

  test('search matches name or TapTag; empty returns everyone', () async {
    final byName = await directory.search('okafor');
    expect(byName.map((r) => r.tapTag), ['eunice']);

    final byTag = await directory.search('@raf');
    expect(byTag.map((r) => r.tapTag), ['rafiu']);

    expect(await directory.search(''), hasLength(11));
  });
}
