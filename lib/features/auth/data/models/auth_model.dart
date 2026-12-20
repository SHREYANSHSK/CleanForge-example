import 'package:shopforge_demo/features/auth/domain/entities/auth_entity.dart';

/// DTO model representing the DummyJSON `/auth/login` response payload.
class AuthModel {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String image;
  final String accessToken;

  const AuthModel({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.image,
    required this.accessToken,
  });

  /// Parses a JSON map returned by `POST /auth/login`.
  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      image: json['image'] as String? ?? '',
      accessToken: json['accessToken'] as String? ?? '',
    );
  }

  /// Serializes this model to JSON.
  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'email': email,
    'firstName': firstName,
    'lastName': lastName,
    'image': image,
    'accessToken': accessToken,
  };

  /// Maps this DTO model to its immutable domain [AuthEntity].
  AuthEntity toEntity() => AuthEntity(
    id: id,
    username: username,
    email: email,
    firstName: firstName,
    lastName: lastName,
    image: image,
    accessToken: accessToken,
  );
}
