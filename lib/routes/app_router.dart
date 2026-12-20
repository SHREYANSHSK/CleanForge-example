// [CLEANFORGE:products:START]
import 'package:shopforge_demo/features/products/presentation/pages/product_detail_page.dart';
import 'package:shopforge_demo/features/products/presentation/pages/products_page.dart';
// [CLEANFORGE:products:END]
// [CLEANFORGE:auth:START]
import 'package:shopforge_demo/features/auth/presentation/pages/auth_page.dart';
// [CLEANFORGE:auth:END]
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:shopforge_demo/app/page_not_found.dart';
import 'package:shopforge_demo/common/core/utils/navigator_observer/app_navigator_observer.dart';
import 'package:shopforge_demo/routes/app_routes.dart';

class AppRouter {
  const AppRouter._();

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: AppRoutes.auth,
    observers: [AppNavigatorObserver()],
    errorBuilder: (context, state) => const PageNotFound(),
    routes: [
      // [CLEANFORGE:auth:START]
      GoRoute(
        path: AppRoutes.auth,
        name: 'auth',
        builder: (context, state) {
          return const AuthPage();
        },
      ),
      // [CLEANFORGE:auth:END]
      // [CLEANFORGE:products:START]
      GoRoute(
        path: AppRoutes.products,
        name: 'products',
        builder: (context, state) {
          return const ProductsPage();
        },
      ),
      GoRoute(
        path: AppRoutes.productDetail,
        name: 'productDetail',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
          return ProductDetailPage(productId: id);
        },
      ),
      // [CLEANFORGE:products:END]
    ],
  );
}
