import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shopforge_demo/app/di/service_locator.dart';
import 'package:shopforge_demo/common/resources/app_resources.dart';
import 'package:shopforge_demo/common/widgets/theme_switch_icon.dart';
import 'package:shopforge_demo/features/products/presentation/cubit/products_cubit.dart';
import 'package:shopforge_demo/features/products/presentation/cubit/products_state.dart';
import 'package:shopforge_demo/features/products/presentation/widgets/products_widget.dart';
import 'package:shopforge_demo/routes/app_routes.dart';

/// Screen 2: Pull-to-refresh product catalog backed by DummyJSON `/products`.
class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProductsCubit>(
      create: (_) => sl<ProductsCubit>()..fetchProductsData(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.productsTitle),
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
                    context.read<ProductsCubit>().fetchProductsData(),
              ),
              ProductsLoaded(:final data) =>
                data.isEmpty
                    ? const Center(child: Text(AppStrings.emptyProductsMessage))
                    : RefreshIndicator(
                        onRefresh: () =>
                            context.read<ProductsCubit>().fetchProductsData(),
                        child: ListView.builder(
                          padding: const EdgeInsets.all(AppSizes.lg),
                          itemCount: data.length,
                          itemBuilder: (context, index) {
                            final product = data[index];
                            return ProductCard(
                              product: product,
                              onTap: () => context.push(
                                AppRoutes.productDetailPath(product.id),
                              ),
                            );
                          },
                        ),
                      ),
              GetProductByIdLoaded() => const SizedBox.shrink(),
            };
          },
        ),
      ),
    );
  }
}
