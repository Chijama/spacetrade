/// A TapPay user who can receive money.
final class Recipient {
  const Recipient({required this.tapTag, required this.fullName});

  /// Normalised TapTag: lowercase, without the leading '@'.
  final String tapTag;
  final String fullName;

  /// TapTag as shown in the UI, e.g. @johndoe.
  String get handle => '@$tapTag';

  @override
  bool operator ==(Object other) =>
      other is Recipient && other.tapTag == tapTag && other.fullName == fullName;

  @override
  int get hashCode => Object.hash(tapTag, fullName);
}

/// Turns what the user typed into a TapTag: trims, drops a leading '@',
/// lowercases. " @JohnDoe" becomes "johndoe".
String normalizeTapTag(String input) =>
    input.trim().replaceFirst(RegExp('^@'), '').toLowerCase();

/// Whether [recipient]'s name or TapTag contains [query] (any case, '@'
/// optional). An empty query matches everyone.
bool matchesQuery(Recipient recipient, String query) {
  final q = normalizeTapTag(query);
  return q.isEmpty ||
      recipient.tapTag.contains(q) ||
      recipient.fullName.toLowerCase().contains(q);
}
