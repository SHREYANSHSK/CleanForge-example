import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shopforge_demo/common/core/utils/errors/failures.dart';
import 'package:shopforge_demo/common/core/utils/errors/result.dart';
import 'package:shopforge_demo/features/auth/domain/entities/auth_entity.dart';
import 'package:shopforge_demo/features/auth/domain/entities/auth_request_entity.dart';
import 'package:shopforge_demo/features/auth/domain/repositories/auth_repository.dart';
import 'package:shopforge_demo/features/auth/domain/usecases/auth_usecase.dart';
import 'package:shopforge_demo/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:shopforge_demo/features/auth/presentation/cubit/auth_state.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockRepository;
  late GetAuthUseCase useCase;

  setUpAll(() {
    registerFallbackValue(
      const AuthRequestEntity(username: 'emilys', password: 'password'),
    );
  });

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = GetAuthUseCase(mockRepository);
  });

  group('AuthCubit.login', () {
    const entity = AuthEntity(
      id: 1,
      username: 'emilys',
      email: 'emily.johnson@x.dummyjson.com',
      firstName: 'Emily',
      lastName: 'Johnson',
      image: 'https://dummyjson.com/icon/emilys/128',
      accessToken: 'jwt-token',
    );

    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthLoaded] when login succeeds',
      build: () {
        when(() => mockRepository.getAuthData(request: any(named: 'request')))
            .thenAnswer((_) async => const Success(entity));
        return AuthCubit(getAuthUseCase: useCase);
      },
      act: (cubit) => cubit.login(username: 'emilys', password: 'emilyspass'),
      expect: () => [const AuthLoading(), const AuthLoaded(entity)],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthError] when login fails',
      build: () {
        when(() => mockRepository.getAuthData(request: any(named: 'request')))
            .thenAnswer((_) async => const Err(ServerFailure('Invalid login')));
        return AuthCubit(getAuthUseCase: useCase);
      },
      act: (cubit) => cubit.login(username: 'emilys', password: 'wrong'),
      expect: () => [const AuthLoading(), const AuthError('Invalid login')],
    );
  });
}
