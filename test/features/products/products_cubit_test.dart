import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shopforge_demo/common/core/utils/errors/failures.dart';
import 'package:shopforge_demo/common/core/utils/errors/result.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_entity.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_request_entity.dart';
import 'package:shopforge_demo/features/products/domain/repositories/products_repository.dart';
import 'package:shopforge_demo/features/products/domain/usecases/get_product_by_id_usecase.dart';
import 'package:shopforge_demo/features/products/domain/usecases/products_usecase.dart';
import 'package:shopforge_demo/features/products/presentation/cubit/products_cubit.dart';
import 'package:shopforge_demo/features/products/presentation/cubit/products_state.dart';

class MockProductsRepository extends Mock implements ProductsRepository {}

void main() {
  late MockProductsRepository mockRepository;
  late GetProductsUseCase getProductsUseCase;
  late GetProductByIdUseCase getProductByIdUseCase;

  const sampleProduct = ProductEntity(
    id: 1,
    title: 'Essence Mascara Lash Princess',
    description: 'Popular volumizing and lengthening mascara.',
    category: 'beauty',
    price: 9.99,
    discountPercentage: 7.17,
    rating: 4.94,
    stock: 5,
    brand: 'Essence',
    thumbnail:
        'https://cdn.dummyjson.com/products/images/beauty/1/thumbnail.png',
  );

  setUpAll(() {
    registerFallbackValue(const ProductsRequestEntity(limit: 20));
  });

  setUp(() {
    mockRepository = MockProductsRepository();
    getProductsUseCase = GetProductsUseCase(mockRepository);
    getProductByIdUseCase = GetProductByIdUseCase(mockRepository);
  });

  ProductsCubit buildCubit() => ProductsCubit(
    getProductsUseCase: getProductsUseCase,
    getProductByIdUseCase: getProductByIdUseCase,
  );

  group('ProductsCubit.fetchProductsData', () {
    blocTest<ProductsCubit, ProductsState>(
      'emits [ProductsLoading, ProductsLoaded] when catalog fetch succeeds',
      build: () {
        when(
          () => mockRepository.getProductsData(request: any(named: 'request')),
        ).thenAnswer((_) async => const Success([sampleProduct]));
        return buildCubit();
      },
      act: (cubit) => cubit.fetchProductsData(),
      expect: () => [
        const ProductsLoading(),
        const ProductsLoaded([sampleProduct]),
      ],
    );

    blocTest<ProductsCubit, ProductsState>(
      'emits [ProductsLoading, ProductsError] when catalog fetch fails',
      build: () {
        when(
          () => mockRepository.getProductsData(request: any(named: 'request')),
        ).thenAnswer((_) async => const Err(ServerFailure('Server error')));
        return buildCubit();
      },
      act: (cubit) => cubit.fetchProductsData(),
      expect: () => [
        const ProductsLoading(),
        const ProductsError('Server error'),
      ],
    );
  });

  group('ProductsCubit.getProductById', () {
    blocTest<ProductsCubit, ProductsState>(
      'emits [ProductsLoading, GetProductByIdLoaded] when detail fetch succeeds',
      build: () {
        when(() => mockRepository.getProductById(id: 1))
            .thenAnswer((_) async => const Success(sampleProduct));
        return buildCubit();
      },
      act: (cubit) => cubit.getProductById(id: 1),
      expect: () => [
        const ProductsLoading(),
        const GetProductByIdLoaded(sampleProduct),
      ],
    );

    blocTest<ProductsCubit, ProductsState>(
      'emits [ProductsLoading, ProductsError] when detail fetch fails',
      build: () {
        when(() => mockRepository.getProductById(id: 1))
            .thenAnswer((_) async => const Err(NetworkFailure('No internet')));
        return buildCubit();
      },
      act: (cubit) => cubit.getProductById(id: 1),
      expect: () => [
        const ProductsLoading(),
        const ProductsError('No internet'),
      ],
    );
  });
}
