abstract class APIEndpoints {
  // [CLEANFORGE:auth:START]
  static const String loginEndPoint = '/auth/login';
  // [CLEANFORGE:auth:END]
  // [CLEANFORGE:products:START]
  static const String productsEndPoint = '/products';
  static String getProductByIdEndPoint(int id) => '/products/$id';
  // [CLEANFORGE:products:END]
}
