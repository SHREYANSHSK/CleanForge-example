# ShopForge Demo (`shopforge_demo`)

A complete, compiling, tested Flutter Clean Architecture example application built with **[CleanForge](https://github.com/SHREYANSHSK/cleanforge-cli)** and the live **[DummyJSON REST API](https://dummyjson.com)**.

See [`BENCHMARKS.md`](BENCHMARKS.md) for measured token-consumption and architecture benchmarks comparing **with vs. without CleanForge**.

---

## Architecture Stack (`cleanforge.yaml`)

Configured with the **`production`** preset:

- **State Management:** `flutter_bloc` (`Cubit` + sealed states)
- **Routing:** `go_router` (`AppRouter` + centralized `AppRoutes`)
- **HTTP Client:** `dio` (wrapped behind abstract `RestClient` + `NetworkInfo`)
- **Serialization:** Dart 3 manual `fromJson` / `toJson` / `toEntity()`
- **Local Storage:** `shared_preferences` (`LocalClient` + `LocalKeys`)
- **Secure Storage:** `flutter_secure_storage` (`SecureStorageClient` for JWT access token)
- **Error Handling:** Dart 3 `sealed class Result<T>` (`Success<T>` / `Err<T>`)
- **Domain Mode:** Strict 3-layer Clean Architecture with explicit `UseCase` classes (`lean_domain: false`)
- **Dependency Injection:** `get_it` (`lib/app/di/service_locator.dart`)

---

## Screens & User Flow

```mermaid
flowchart LR
  A["Screen 1: AuthPage\n(/auth)\nPOST /auth/login"] -->|"AuthLoaded\ncontext.go(AppRoutes.products)"| B["Screen 2: ProductsPage\n(/products)\nGET /products?limit=20"]
  B -->|"Tap product card\ncontext.push(/products/:id)"| C["Screen 3: ProductDetailPage\n(/products/:id)\nGET /products/:id"]
  C -->|"Back button"| B
```

1. **Screen 1 — Login (`lib/features/auth/presentation/pages/auth_page.dart`)**
   - Authenticates against `POST https://dummyjson.com/auth/login` with `username`, `password`, and `expiresInMins: 30`.
   - Pre-filled with DummyJSON test credentials (`emilys` / `emilyspass`) and a helper banner for instant demo login.
   - Stores returned JWT `accessToken` securely via `SecureStorageClient` and user ID via `LocalKeys.userId`.
   - Shows loading spinner on `AuthLoading`, error `SnackBar` on `AuthError`, and navigates to `AppRoutes.products` on `AuthLoaded`.

   <table><tr><td><img src="images/login_dark.png" alt="login dark image" width="300"></td><td><img src="images/login_light.png" alt="login light image" width="300"></td></tr></table>


2. **Screen 2 — Product Catalog (`lib/features/products/presentation/pages/products_page.dart`)**
   - Fetches `GET https://dummyjson.com/products?limit=20` on open with pull-to-refresh support.
   - Displays thumbnail (`Image.network` with error placeholder), title, category chip, rating, and formatted `$price`.
   - Tapping a card navigates to `/products/:id`.

<table><tr><td><img src="images/product_dark.png" alt="product dark image" width="300"></td><td><img src="images/product_light.png" alt="product light image" width="300"></td></tr></table>



3. **Screen 3 — Product Detail (`lib/features/products/presentation/pages/product_detail_page.dart`)**
   - Calls `getProductById(id: productId)` (`GET https://dummyjson.com/products/$id`).
   - Displays full description, brand, category, stock availability badge, discount percentage, rating, and back navigation.

<table><tr><td><img src="images/product_detail_dark.png" alt="product detail dark image" width="300"></td><td><img src="images/product_detail_light.png" alt="product detail light image" width="300"></td></tr></table>


---

## Getting Started

### Prerequisites
- Flutter SDK (`>=3.22.0`, project configured with `3.50.2`)
- Dart SDK (`^3.14.0`)

### Environment Configuration
`.env` is pre-configured with:
```env
BASE_URL=https://dummyjson.com
API_BASE_URL=https://dummyjson.com
```

### Run & Verify
```bash
flutter pub get
dart format lib test
dart analyze --fatal-infos
flutter test
flutter run
```

---

## CleanForge Commands Used

```bash
cleanforge remove home --force
cleanforge feature auth
cleanforge feature products
cleanforge --% method products getProductById --return "Product" --params "int id" --http get --endpoint "/products/{id}" --no-interactive
```

## Verification Results

- `dart analyze --fatal-infos`: **No issues found**
- `flutter test`: **6/6 tests passed** (`mocktail` + `blocTest` covering `AuthCubit.login`, `ProductsCubit.fetchProductsData`, and `ProductsCubit.getProductById` success and failure transitions)
