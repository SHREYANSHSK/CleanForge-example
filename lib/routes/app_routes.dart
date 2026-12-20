class AppRoutes {
  AppRoutes._();

  static const pageNotFound = '/pageNotFound';
  // [CLEANFORGE:auth:START]
  static const auth = '/auth';
  // [CLEANFORGE:auth:END]
  // [CLEANFORGE:products:START]
  static const products = '/products';
  static const productDetail = '/products/:id';
  static String productDetailPath(int id) => '/products/$id';
  // [CLEANFORGE:products:END]
}
