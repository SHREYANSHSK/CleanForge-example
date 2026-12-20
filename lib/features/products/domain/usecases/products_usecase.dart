import 'package:shopforge_demo/common/core/utils/type_def/type_def.dart';
import 'package:shopforge_demo/common/core/utils/use_cases/use_cases.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_entity.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_request_entity.dart';
import 'package:shopforge_demo/features/products/domain/repositories/products_repository.dart';

/// Fetches the DummyJSON product catalog list.
class GetProductsUseCase
    implements
        UseCaseWithParams<List<ProductEntity>, GetProductsDataUseCaseParams> {
  final ProductsRepository repository;

  const GetProductsUseCase(this.repository);

  @override
  ResultFuture<List<ProductEntity>> call(
    GetProductsDataUseCaseParams params,
  ) async {
    return repository.getProductsData(request: params.request);
  }
}

class GetProductsDataUseCaseParams {
  final ProductsRequestEntity request;

  const GetProductsDataUseCaseParams({required this.request});
}
