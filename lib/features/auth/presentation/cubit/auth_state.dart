import 'package:shopforge_demo/features/auth/domain/entities/auth_entity.dart';

/// Sealed UI states for the authentication login flow.
sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoading extends AuthState {
  const AuthLoading();
}

final class AuthLoaded extends AuthState {
  const AuthLoaded(this.data);

  final AuthEntity data;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthLoaded && other.data == data;
  }

  @override
  int get hashCode => data.hashCode;
}

final class AuthError extends AuthState {
  const AuthError(this.message);

  final String message;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthError && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}
