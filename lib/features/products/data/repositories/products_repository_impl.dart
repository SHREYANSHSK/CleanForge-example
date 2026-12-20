import 'package:shopforge_demo/common/core/utils/errors/exceptions.dart';
import 'package:shopforge_demo/common/core/utils/errors/failures.dart';
import 'package:shopforge_demo/common/core/utils/errors/result.dart';
import 'package:shopforge_demo/common/core/utils/logger/app_logger.dart';
import 'package:shopforge_demo/common/core/utils/type_def/type_def.dart';
import 'package:shopforge_demo/features/products/data/datasources/local/products_local_datasource.dart';
import 'package:shopforge_demo/features/products/data/datasources/remote/products_remote_datasource.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_entity.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_request_entity.dart';
import 'package:shopforge_demo/features/products/domain/repositories/products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource remoteDataSource;
  final ProductsLocalDataSource localDataSource;

  ProductsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  ResultFuture<List<ProductEntity>> getProductsData({
    required ProductsRequestEntity request,
  }) async {
    try {
      final models = await remoteDataSource.fetchProductsData(request);
      return Success(models.map((m) => m.toEntity()).toList());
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
      Log.error('Unexpected error in ProductsRepositoryImpl', e, stackTrace);
      return Err(ServerFailure(e.toString()));
    }
  }

  @override
  ResultFuture<ProductEntity> getProductById({required int id}) async {
    try {
      final result = await remoteDataSource.getProductById(id: id);
      return Success(result.toEntity());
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
      Log.error(
        'Unexpected error in ProductsRepositoryImpl.getProductById',
        e,
        stackTrace,
      );
      return Err(ServerFailure(e.toString()));
    }
  }
}
