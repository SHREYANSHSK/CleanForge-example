import 'package:shopforge_demo/common/core/utils/use_cases/use_cases.dart';
import 'package:shopforge_demo/common/core/utils/errors/result.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_entity.dart';
import 'package:shopforge_demo/features/products/domain/repositories/products_repository.dart';

class GetProductByIdUseCase
    implements UseCaseWithParams<ProductEntity, GetProductByIdUseCaseParams> {
  final ProductsRepository repository;

  GetProductByIdUseCase(this.repository);

  @override
  Future<Result<ProductEntity>> call(GetProductByIdUseCaseParams params) async {
    return repository.getProductById(id: params.id);
  }
}

class GetProductByIdUseCaseParams {
  final int id;

  const GetProductByIdUseCaseParams({required this.id});
}
