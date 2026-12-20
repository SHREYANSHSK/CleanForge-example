# Changelog

All notable changes to this project will be documented in this file.

## [Unreleased]

### Added
- `auth` feature (Screen 1: `AuthPage`, `AuthWidget`, `AuthCubit`, `AuthState`, `AuthEntity`, `AuthModel`, `AuthRequestEntity`, `AuthRequestModel`, `AuthRepository`, `AuthRemoteDataSource`, `AuthLocalDataSource`, `GetAuthUseCase`) wired to DummyJSON `POST /auth/login`.
- `products` feature (Screen 2: `ProductsPage`, Screen 3: `ProductDetailPage`, `ProductCard`, `ProductsErrorView`, `ProductDetailContent`, `ProductsCubit`, `ProductsState`, `ProductEntity`, `ProductModel`, `ProductsRequestEntity`, `ProductsRequestModel`, `ProductsRepository`, `ProductsRemoteDataSource`, `ProductsLocalDataSource`, `GetProductsUseCase`, `GetProductByIdUseCase`) wired to DummyJSON `GET /products?limit=20` and `GET /products/$id`.
- Centralized strings and icons in `AppStrings` and `AppIcons`, and `/products/:id` route in `AppRoutes` and `AppRouter`.
- Unit tests in `test/features/auth/auth_cubit_test.dart` and `test/features/products/products_cubit_test.dart` using `mocktail` and `bloc_test`.
- `BENCHMARKS.md` documenting exact CleanForge vs. manual token consumption metrics and architectural benefits.

### Changed
- Configured `.env` with `BASE_URL=https://dummyjson.com` for `DioClient`.
- Updated `AppRouter` initial location to `AppRoutes.auth` with distinct route names.
- Updated `README.md` with architecture stack, screen flow, setup instructions, and verification results.

### Removed
- Starter `home` feature removed cleanly via `cleanforge remove home --force`.
