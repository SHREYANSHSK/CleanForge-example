/// Immutable domain entity representing an authenticated DummyJSON user.
class AuthEntity {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String image;
  final String accessToken;

  const AuthEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.image,
    required this.accessToken,
  });

  /// Returns the user's display name.
  String get fullName => '$firstName $lastName'.trim();

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthEntity &&
        other.id == id &&
        other.username == username &&
        other.email == email &&
        other.firstName == firstName &&
        other.lastName == lastName &&
        other.image == image &&
        other.accessToken == accessToken;
  }

  @override
  int get hashCode =>
      Object.hash(id, username, email, firstName, lastName, image, accessToken);
}
