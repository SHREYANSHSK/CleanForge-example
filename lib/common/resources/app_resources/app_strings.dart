/// Centralized static UI strings shared across the application.
class AppStrings {
  const AppStrings._();

  static const String title = 'ShopForge Demo';
  static const String pageNotFound = 'Page Not Found';

  // Auth
  static const String loginTitle = 'Sign In';
  static const String loginSubtitle = 'Sign in to explore the DummyJSON store';
  static const String demoCredentialsBanner =
      'Pre-filled with DummyJSON test credentials (emilys / emilyspass) for instant demo login.';
  static const String usernameLabel = 'Username';
  static const String usernameHint = 'Enter username';
  static const String passwordLabel = 'Password';
  static const String passwordHint = 'Enter password';
  static const String signInButton = 'Sign In';
  static const String defaultDemoUsername = 'emilys';
  static const String defaultDemoPassword = 'emilyspass';

  // Products
  static const String productsTitle = 'Products';
  static const String productDetailTitle = 'Product Detail';
  static const String retryButton = 'Retry';
  static const String emptyProductsMessage = 'No products available.';
  static const String inStock = 'In Stock';
  static const String outOfStock = 'Out of Stock';
  static const String descriptionLabel = 'Description';
  static const String brandLabel = 'Brand';
  static const String categoryLabel = 'Category';
  static const String genericBrand = 'Unbranded';
  static const String errorPrefix = 'Error';
}
