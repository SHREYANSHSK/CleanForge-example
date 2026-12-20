import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shopforge_demo/app/di/service_locator.dart';
import 'package:shopforge_demo/common/resources/app_resources.dart';
import 'package:shopforge_demo/common/resources/multimedia_resources/app_icons.dart';
import 'package:shopforge_demo/common/widgets/theme_switch_icon.dart';
import 'package:shopforge_demo/features/products/presentation/cubit/products_cubit.dart';
import 'package:shopforge_demo/features/products/presentation/cubit/products_state.dart';
import 'package:shopforge_demo/features/products/presentation/widgets/products_widget.dart';
import 'package:shopforge_demo/routes/app_routes.dart';

/// Screen 3: Product detail page fetching full data via `getProductById`.
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProductsCubit>(
      create: (_) => sl<ProductsCubit>()..getProductById(id: productId),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(AppIcons.back),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(AppRoutes.products);
              }
            },
          ),
          title: const Text(AppStrings.productDetailTitle),
          actions: const [ThemeSwitchIcon()],
        ),
        body: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            return switch (state) {
              ProductsInitial() || ProductsLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              ProductsError(:final message) => ProductsErrorView(
                message: message,
                onRetry: () =>
                    context.read<ProductsCubit>().getProductById(id: productId),
              ),
              GetProductByIdLoaded(:final data) => ProductDetailContent(
                product: data,
              ),
              ProductsLoaded() => const SizedBox.shrink(),
            };
          },
        ),
      ),
    );
  }
}
