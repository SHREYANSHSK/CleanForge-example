import 'package:shopforge_demo/features/products/domain/entities/products_request_entity.dart';

/// DTO model representing query parameters for `GET /products`.
class ProductsRequestModel {
  final int limit;

  const ProductsRequestModel({this.limit = 20});

  factory ProductsRequestModel.fromEntity(ProductsRequestEntity entity) {
    return ProductsRequestModel(limit: entity.limit);
  }

  Map<String, dynamic> toQueryParameters() => {'limit': limit};
}
