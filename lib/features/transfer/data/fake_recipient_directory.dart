import 'package:collection/collection.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';
import 'package:spacetrade/features/transfer/domain/recipient_directory.dart';

/// Ten mock TapPay users plus one whose account rejects transfers.
class FakeRecipientDirectory implements RecipientDirectory {
  FakeRecipientDirectory({
    this.lookupLatency = const Duration(milliseconds: 600),
    this.searchLatency = const Duration(milliseconds: 200),
  });

  final Duration lookupLatency;
  final Duration searchLatency;

  /// Exists, but transfers to it fail (see `FakeTransferRepository`).
  static const frozenTapTag = 'frozen';

  static const recipients = [
    Recipient(tapTag: 'johndoe', fullName: 'John Doe'),
    Recipient(tapTag: 'eunice', fullName: 'Eunice Okafor'),
    Recipient(tapTag: 'rafiu', fullName: 'Rafiu Bello'),
    Recipient(tapTag: 'chidera', fullName: 'Chidera Nwosu'),
    Recipient(tapTag: 'tunde', fullName: 'Tunde Adeyemi'),
    Recipient(tapTag: 'amaka', fullName: 'Amaka Eze'),
    Recipient(tapTag: 'wanjiru', fullName: 'Wanjiru Kamau'),
    Recipient(tapTag: 'kwame', fullName: 'Kwame Mensah'),
    Recipient(tapTag: 'fatima', fullName: 'Fatima Sani'),
    Recipient(tapTag: 'ifeoma', fullName: 'Ifeoma Obi'),
    Recipient(tapTag: frozenTapTag, fullName: 'Frozen Account'),
  ];

  @override
  Future<Recipient?> lookup(String tapTag) async {
    await Future<void>.delayed(lookupLatency);
    final tag = normalizeTapTag(tapTag);
    return recipients.firstWhereOrNull((r) => r.tapTag == tag);
  }

  @override
  Future<List<Recipient>> search(String query) async {
    await Future<void>.delayed(searchLatency);
    final q = normalizeTapTag(query);
    if (q.isEmpty) return recipients;
    return recipients
        .where(
          (r) => r.tapTag.contains(q) || r.fullName.toLowerCase().contains(q),
        )
        .toList();
  }
}
