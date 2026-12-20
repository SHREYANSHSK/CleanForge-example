import 'package:shopforge_demo/features/auth/domain/entities/auth_request_entity.dart';

/// DTO model for serializing login credentials sent to `POST /auth/login`.
class AuthRequestModel {
  final String username;
  final String password;
  final int expiresInMins;

  const AuthRequestModel({
    required this.username,
    required this.password,
    this.expiresInMins = 30,
  });

  factory AuthRequestModel.fromEntity(AuthRequestEntity entity) {
    return AuthRequestModel(
      username: entity.username,
      password: entity.password,
      expiresInMins: entity.expiresInMins,
    );
  }

  Map<String, dynamic> toJson() => {
    'username': username,
    'password': password,
    'expiresInMins': expiresInMins,
  };
}
