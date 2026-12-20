/// Immutable login request payload for DummyJSON authentication.
class AuthRequestEntity {
  final String username;
  final String password;
  final int expiresInMins;

  const AuthRequestEntity({
    required this.username,
    required this.password,
    this.expiresInMins = 30,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthRequestEntity &&
        other.username == username &&
        other.password == password &&
        other.expiresInMins == expiresInMins;
  }

  @override
  int get hashCode => Object.hash(username, password, expiresInMins);
}
