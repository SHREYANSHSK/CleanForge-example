// [CLEANFORGE:products:START]
import 'package:shopforge_demo/features/products/data/datasources/local/products_local_datasource.dart';
import 'package:shopforge_demo/features/products/data/datasources/remote/products_remote_datasource.dart';
import 'package:shopforge_demo/features/products/data/repositories/products_repository_impl.dart';
import 'package:shopforge_demo/features/products/domain/repositories/products_repository.dart';
import 'package:shopforge_demo/features/products/domain/usecases/products_usecase.dart';
import 'package:shopforge_demo/features/products/presentation/cubit/products_cubit.dart';
// [CLEANFORGE:products:END]
// [CLEANFORGE:auth:START]
import 'package:shopforge_demo/features/auth/data/datasources/local/auth_local_datasource.dart';
import 'package:shopforge_demo/features/auth/data/datasources/remote/auth_remote_datasource.dart';
import 'package:shopforge_demo/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:shopforge_demo/features/auth/domain/repositories/auth_repository.dart';
import 'package:shopforge_demo/features/auth/domain/usecases/auth_usecase.dart';
import 'package:shopforge_demo/features/auth/presentation/cubit/auth_cubit.dart';
// [CLEANFORGE:auth:END]
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:shopforge_demo/common/resources/network_resources/network_info/network_info.dart';

import 'package:shopforge_demo/common/resources/network_resources/rest_client/clients/dio_client/dio_client.dart';

import 'package:shopforge_demo/common/resources/network_resources/rest_client/rest_client.dart';

import 'package:shopforge_demo/features/products/domain/usecases/get_product_by_id_usecase.dart';

final GetIt sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Core
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfo(connectivity: Connectivity()),
  );

  sl.registerLazySingleton<RestClient>(
    () => DioClient(networkInfo: sl<NetworkInfo>()),
  );
  // [CLEANFORGE:auth:START]
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<RestClient>()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl<AuthRemoteDataSource>(),
      localDataSource: sl<AuthLocalDataSource>(),
    ),
  );
  sl.registerLazySingleton<GetAuthUseCase>(
    () => GetAuthUseCase(sl<AuthRepository>()),
  );
  sl.registerFactory<AuthCubit>(
    () => AuthCubit(getAuthUseCase: sl<GetAuthUseCase>()),
  );
  // [CLEANFORGE:auth:END]
  // [CLEANFORGE:products:START]
  sl.registerLazySingleton<ProductsRemoteDataSource>(
    () => ProductsRemoteDataSourceImpl(sl<RestClient>()),
  );
  sl.registerLazySingleton<ProductsLocalDataSource>(
    () => ProductsLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<ProductsRepository>(
    () => ProductsRepositoryImpl(
      remoteDataSource: sl<ProductsRemoteDataSource>(),
      localDataSource: sl<ProductsLocalDataSource>(),
    ),
  );
  sl.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(sl<ProductsRepository>()),
  );
  sl.registerFactory<ProductsCubit>(
    () => ProductsCubit(
      getProductsUseCase: sl<GetProductsUseCase>(),
      getProductByIdUseCase: sl<GetProductByIdUseCase>(),
    ),
  );
  sl.registerLazySingleton<GetProductByIdUseCase>(
    () => GetProductByIdUseCase(sl<ProductsRepository>()),
  );
  // [CLEANFORGE:products:END]
}
