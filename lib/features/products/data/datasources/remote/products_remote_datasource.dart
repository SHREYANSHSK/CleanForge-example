import 'package:shopforge_demo/common/core/utils/errors/exceptions.dart';
import 'package:shopforge_demo/common/core/utils/logger/app_logger.dart';
import 'package:shopforge_demo/common/resources/network_resources/api_endpoints.dart';
import 'package:shopforge_demo/common/resources/network_resources/rest_client/rest_client.dart';
import 'package:shopforge_demo/features/products/data/models/products_model.dart';
import 'package:shopforge_demo/features/products/data/models/products_request_model.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_request_entity.dart';

abstract class ProductsRemoteDataSource {
  /// Fetches a list of products from `GET /products?limit=...`.
  Future<List<ProductModel>> fetchProductsData(ProductsRequestEntity request);

  /// Fetches a single product from `GET /products/$id`.
  Future<ProductModel> getProductById({required int id});
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final RestClient _restClient;

  ProductsRemoteDataSourceImpl(this._restClient);

  @override
  Future<List<ProductModel>> fetchProductsData(
    ProductsRequestEntity request,
  ) async {
    try {
      final requestModel = ProductsRequestModel.fromEntity(request);
      final response = await _restClient.get(
        APIEndpoints.productsEndPoint,
        queryParameters: requestModel.toQueryParameters(),
      );
      final map = response as Map<String, dynamic>;
      final rawList = map['products'] as List<dynamic>? ?? const [];
      return rawList
          .whereType<Map<String, dynamic>>()
          .map(ProductModel.fromJson)
          .toList();
    } on NoInternetException {
      rethrow;
    } on APIException {
      rethrow;
    } catch (e, stackTrace) {
      Log.warning(
        'Unexpected error while fetching products catalog',
        e,
        stackTrace,
      );
      throw APIException(message: e.toString(), statusCode: -1);
    }
  }

  @override
  Future<ProductModel> getProductById({required int id}) async {
    try {
      final response = await _restClient.get(
        APIEndpoints.getProductByIdEndPoint(id),
      );
      return ProductModel.fromJson(response as Map<String, dynamic>);
    } on NoInternetException {
      rethrow;
    } on APIException {
      rethrow;
    } catch (e, stackTrace) {
      Log.warning('Unexpected error in getProductById', e, stackTrace);
      throw APIException(message: e.toString(), statusCode: -1);
    }
  }
}
