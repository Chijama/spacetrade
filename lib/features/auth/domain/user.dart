/// The signed-in person.
final class User {
  const User({required this.id, required this.email, required this.firstName});

  final String id;
  final String email;
  final String firstName;

  @override
  bool operator ==(Object other) =>
      other is User &&
      other.id == id &&
      other.email == email &&
      other.firstName == firstName;

  @override
  int get hashCode => Object.hash(id, email, firstName);
}
