import 'package:shopforge_demo/common/core/utils/type_def/type_def.dart';
import 'package:shopforge_demo/common/core/utils/use_cases/use_cases.dart';
import 'package:shopforge_demo/features/auth/domain/entities/auth_entity.dart';
import 'package:shopforge_demo/features/auth/domain/entities/auth_request_entity.dart';
import 'package:shopforge_demo/features/auth/domain/repositories/auth_repository.dart';

class GetAuthUseCase
    implements UseCaseWithParams<AuthEntity, GetAuthDataUseCaseParams> {
  final AuthRepository repository;

  GetAuthUseCase(this.repository);

  @override
  ResultFuture<AuthEntity> call(GetAuthDataUseCaseParams params) async {
    return repository.getAuthData(request: params.request);
  }
}

class GetAuthDataUseCaseParams {
  final AuthRequestEntity request;

  GetAuthDataUseCaseParams({required this.request});
}
