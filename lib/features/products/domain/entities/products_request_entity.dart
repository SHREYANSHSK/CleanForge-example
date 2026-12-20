/// Immutable query parameters for fetching the DummyJSON product catalog.
class ProductsRequestEntity {
  final int limit;

  const ProductsRequestEntity({this.limit = 20});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductsRequestEntity && other.limit == limit;
  }

  @override
  int get hashCode => limit.hashCode;
}
