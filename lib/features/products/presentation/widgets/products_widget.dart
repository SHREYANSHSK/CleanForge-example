import 'package:material_ui/material_ui.dart';
import 'package:shopforge_demo/common/resources/app_resources.dart';
import 'package:shopforge_demo/common/resources/multimedia_resources/app_icons.dart';
import 'package:shopforge_demo/features/products/domain/entities/products_entity.dart';

/// Product catalog list card displaying thumbnail, title, category chip, rating, and price.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final ProductEntity product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.md),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                child: Image.network(
                  product.thumbnail,
                  width: 84,
                  height: 84,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    width: 84,
                    height: 84,
                    color: colorScheme.surfaceContainerHighest,
                    child: Icon(
                      AppIcons.imagePlaceholder,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              AppGaps.w12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style: theme.textTheme.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    AppGaps.h4,
                    Wrap(
                      spacing: AppSizes.sm,
                      runSpacing: AppSizes.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Chip(
                          label: Text(
                            product.category,
                            style: theme.textTheme.labelSmall,
                          ),
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              AppIcons.star,
                              size: AppSizes.iconSm,
                              color: AppColors.yellow,
                            ),
                            AppGaps.w4,
                            Text(
                              product.rating.toStringAsFixed(1),
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                    AppGaps.h8,
                    Text(
                      product.formattedPrice,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable centered error state with retry action.
class ProductsErrorView extends StatelessWidget {
  const ProductsErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              AppIcons.errorOutline,
              size: AppSizes.huge,
              color: AppColors.red,
            ),
            AppGaps.h12,
            Text(
              '${AppStrings.errorPrefix}: $message',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            AppGaps.h16,
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(AppIcons.refresh),
              label: const Text(AppStrings.retryButton),
            ),
          ],
        ),
      ),
    );
  }
}

/// Detailed product view rendered on Screen 3 (`ProductDetailPage`).
class ProductDetailContent extends StatelessWidget {
  const ProductDetailContent({super.key, required this.product});

  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isInStock = product.stock > 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
            child: AspectRatio(
              aspectRatio: 16 / 10,
              child: Image.network(
                product.thumbnail,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (_, _, _) => Container(
                  color: colorScheme.surfaceContainerHighest,
                  child: Icon(
                    AppIcons.imagePlaceholder,
                    size: AppSizes.huge,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
          AppGaps.h16,
          Text(product.title, style: theme.textTheme.headlineSmall),
          AppGaps.h8,
          Wrap(
            spacing: AppSizes.sm,
            runSpacing: AppSizes.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                product.formattedPrice,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
              if (product.discountPercentage > 0)
                Chip(
                  avatar: const Icon(
                    AppIcons.localOffer,
                    size: AppSizes.iconSm,
                    color: AppColors.green,
                  ),
                  label: Text(
                    '-${product.discountPercentage.toStringAsFixed(1)}%',
                    style: theme.textTheme.labelMedium,
                  ),
                  backgroundColor: AppColors.greenBg,
                  side: BorderSide.none,
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    AppIcons.star,
                    size: AppSizes.iconMd,
                    color: AppColors.yellow,
                  ),
                  AppGaps.w4,
                  Text(
                    product.rating.toStringAsFixed(2),
                    style: theme.textTheme.titleSmall,
                  ),
                ],
              ),
            ],
          ),
          AppGaps.h16,
          Wrap(
            spacing: AppSizes.sm,
            runSpacing: AppSizes.sm,
            children: [
              Chip(
                label: Text('${AppStrings.categoryLabel}: ${product.category}'),
              ),
              Chip(
                label: Text(
                  '${AppStrings.brandLabel}: ${product.brand ?? AppStrings.genericBrand}',
                ),
              ),
              Chip(
                avatar: Icon(
                  AppIcons.inventory,
                  size: AppSizes.iconSm,
                  color: isInStock ? AppColors.green : AppColors.red,
                ),
                label: Text(
                  isInStock
                      ? '${AppStrings.inStock} (${product.stock})'
                      : AppStrings.outOfStock,
                ),
                backgroundColor: isInStock
                    ? AppColors.greenBg
                    : AppColors.redBg,
                side: BorderSide.none,
              ),
            ],
          ),
          AppGaps.h24,
          Text(AppStrings.descriptionLabel, style: theme.textTheme.titleMedium),
          AppGaps.h8,
          Text(product.description, style: theme.textTheme.bodyLarge),
        ],
      ),
    );
  }
}
