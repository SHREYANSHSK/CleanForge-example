import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopforge_demo/common/core/utils/logger/app_logger.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_request_entity.dart';
import 'package:shopforge_demo/features/products/domain/usecases/get_product_by_id_usecase.dart';
import 'package:shopforge_demo/features/products/domain/usecases/products_usecase.dart';
import 'package:shopforge_demo/features/products/presentation/cubit/products_state.dart';

/// Manages product catalog and single-product detail state transitions.
class ProductsCubit extends Cubit<ProductsState> {
  final GetProductsUseCase _getProductsUseCase;
  final GetProductByIdUseCase _getProductByIdUseCase;

  ProductsCubit({
    required this._getProductsUseCase,
    required this._getProductByIdUseCase,
  }) : super(const ProductsInitial());

  /// Loads the DummyJSON product catalog (default [limit] of 20 items).
  Future<void> fetchProductsData({int limit = 20}) async {
    emit(const ProductsLoading());
    try {
      final request = ProductsRequestEntity(limit: limit);

      final result = await _getProductsUseCase(
        GetProductsDataUseCaseParams(request: request),
      );

      if (isClosed) return;
      result.fold((failure) {
        Log.error('Error while fetching products catalog', failure);
        emit(ProductsError(failure.message));
      }, (data) => emit(ProductsLoaded(data)));
    } catch (e, stackTrace) {
      Log.error('Unexpected error fetching products catalog', e, stackTrace);
      if (isClosed) return;
      emit(ProductsError(e.toString()));
    }
  }

  /// Loads full details for a single product identified by [id].
  Future<void> getProductById({required int id}) async {
    emit(const ProductsLoading());
    try {
      final result = await _getProductByIdUseCase(
        GetProductByIdUseCaseParams(id: id),
      );

      if (isClosed) return;
      result.fold((failure) {
        Log.error('Error in getProductById', failure);
        emit(ProductsError(failure.message));
      }, (data) => emit(GetProductByIdLoaded(data)));
    } catch (e, stackTrace) {
      Log.error('Unexpected error in getProductById', e, stackTrace);
      if (isClosed) return;
      emit(ProductsError(e.toString()));
    }
  }
}
