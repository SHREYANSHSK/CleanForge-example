import 'package:flutter/foundation.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_entity.dart';

/// Sealed UI states for the product catalog and product detail screens.
sealed class ProductsState {
  const ProductsState();
}

final class ProductsInitial extends ProductsState {
  const ProductsInitial();
}

final class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

final class ProductsLoaded extends ProductsState {
  const ProductsLoaded(this.data);

  final List<ProductEntity> data;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductsLoaded && listEquals(other.data, data);
  }

  @override
  int get hashCode => Object.hashAll(data);
}

final class ProductsError extends ProductsState {
  const ProductsError(this.message);

  final String message;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductsError && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}

final class GetProductByIdLoaded extends ProductsState {
  const GetProductByIdLoaded(this.data);

  final ProductEntity data;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GetProductByIdLoaded && other.data == data;
  }

  @override
  int get hashCode => data.hashCode;
}
