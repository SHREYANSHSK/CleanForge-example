import 'package:shopforge_demo/common/core/utils/type_def/type_def.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_entity.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_request_entity.dart';

abstract class ProductsRepository {
  /// Fetches a list of products matching [request].
  ResultFuture<List<ProductEntity>> getProductsData({
    required ProductsRequestEntity request,
  });

  /// Fetches full details for the product identified by [id].
  ResultFuture<ProductEntity> getProductById({required int id});
}
