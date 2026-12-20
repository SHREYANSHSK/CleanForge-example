import 'package:shopforge_demo/common/core/utils/errors/exceptions.dart';
import 'package:shopforge_demo/common/core/utils/errors/failures.dart';
import 'package:shopforge_demo/common/core/utils/errors/result.dart';
import 'package:shopforge_demo/common/core/utils/logger/app_logger.dart';
import 'package:shopforge_demo/common/core/utils/type_def/type_def.dart';
import 'package:shopforge_demo/common/resources/secure_storage_resources/secure_storage_client.dart';
import 'package:shopforge_demo/common/resources/storage_resources/local_keys.dart';
import 'package:shopforge_demo/features/auth/data/datasources/local/auth_local_datasource.dart';
import 'package:shopforge_demo/features/auth/data/datasources/remote/auth_remote_datasource.dart';
import 'package:shopforge_demo/features/auth/domain/entities/auth_entity.dart';
import 'package:shopforge_demo/features/auth/domain/entities/auth_request_entity.dart';
import 'package:shopforge_demo/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  ResultFuture<AuthEntity> getAuthData({
    required AuthRequestEntity request,
  }) async {
    try {
      final model = await remoteDataSource.fetchAuthData(request);
      if (model.accessToken.isNotEmpty) {
        await SecureStorageClient.saveAccessToken(model.accessToken);
      }
      await localDataSource.cacheData(LocalKeys.userId, model.id.toString());
      return Success(model.toEntity());
    } on NoInternetException catch (e) {
      Log.warning('No Internet: ${e.message}');
      return Err(NetworkFailure(e.message));
    } on APIException catch (e) {
      Log.error('API Exception: ${e.message}');
      if (e.isUnauthorized) {
        await localDataSource.clearAll();
        return Err(UnauthorizedFailure(e.message));
      }
      return Err(ServerFailure(e.message, e.statusCode));
    } on StorageException catch (e) {
      Log.error('Storage Exception: ${e.message}');
      return Err(CacheFailure(e.message));
    } catch (e, stackTrace) {
      Log.error('Unexpected error in AuthRepositoryImpl', e, stackTrace);
      return Err(ServerFailure(e.toString()));
    }
  }
}
