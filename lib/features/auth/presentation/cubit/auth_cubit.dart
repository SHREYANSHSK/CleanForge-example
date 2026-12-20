import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopforge_demo/common/core/utils/logger/app_logger.dart';
import 'package:shopforge_demo/features/auth/domain/entities/auth_request_entity.dart';
import 'package:shopforge_demo/features/auth/domain/usecases/auth_usecase.dart';
import 'package:shopforge_demo/features/auth/presentation/cubit/auth_state.dart';

/// Manages login state transitions using [GetAuthUseCase].
class AuthCubit extends Cubit<AuthState> {
  final GetAuthUseCase _getAuthUseCase;

  AuthCubit({required this._getAuthUseCase}) : super(const AuthInitial());

  /// Authenticates with DummyJSON using the provided [username] and [password].
  Future<void> login({
    required String username,
    required String password,
    int expiresInMins = 30,
  }) async {
    emit(const AuthLoading());
    try {
      final request = AuthRequestEntity(
        username: username.trim(),
        password: password,
        expiresInMins: expiresInMins,
      );

      final result = await _getAuthUseCase(
        GetAuthDataUseCaseParams(request: request),
      );

      if (isClosed) return;
      result.fold((failure) {
        Log.error('Error while logging in', failure);
        emit(AuthError(failure.message));
      }, (data) => emit(AuthLoaded(data)));
    } catch (e, stackTrace) {
      Log.error('Unexpected error logging in', e, stackTrace);
      if (isClosed) return;
      emit(AuthError(e.toString()));
    }
  }
}
