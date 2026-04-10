// lib/core/constants/app_constants.dart

class AppConstants {
  static const String appName    = 'Farmora';
  static const String appTagline = 'Farm Fresh, Delivered Fast';

  // API base (for future Spring Boot backend)
  static const String baseUrl    = 'https://api.farmora.in/v1';
  static const Duration apiTimeout  = Duration(seconds: 30);
  static const Duration mockDelay   = Duration(milliseconds: 800);

  // Pagination
  static const int pageSize = 20;

  // Image base (picsum for mock)
  static const String productImageBase = 'https://picsum.photos/seed';

  // Cache
  static const Duration imageCacheDuration = Duration(days: 7);

  // Chatbot
  static const String chatbotName     = 'Krishi AI';
  static const String chatbotSubtitle = 'Your farming assistant';

  // Snackbar
  static const Duration snackDuration = Duration(seconds: 2);

  // Animation durations
  static const Duration fastAnim   = Duration(milliseconds: 200);
  static const Duration normalAnim = Duration(milliseconds: 300);
  static const Duration slowAnim   = Duration(milliseconds: 500);
}

class AppStrings {
  // Bottom nav
  static const String home     = 'Home';
  static const String products = 'Products';
  static const String cart     = 'Cart';
  static const String profile  = 'Profile';

  // Home
  static const String searchHint   = 'Search vegetables, fruits, seeds...';
  static const String featured     = 'Featured Products';
  static const String categories   = 'Categories';
  static const String topDeals     = 'Top Deals';
  static const String freshArrival = 'Fresh Arrivals';

  // Product
  static const String addToCart  = 'Add to Cart';
  static const String buyNow     = 'Buy Now';
  static const String outOfStock = 'Out of Stock';
  static const String inStock    = 'In Stock';
  static const String reviews    = 'Reviews';
  static const String description = 'Description';

  // Cart
  static const String myCart   = 'My Cart';
  static const String emptyCart = 'Your cart is empty';
  static const String checkout  = 'Proceed to Checkout';
  static const String total     = 'Total';

  // Auth
  static const String login          = 'Login';
  static const String signup         = 'Sign Up';
  static const String phoneNumber    = 'Phone Number';
  static const String password       = 'Password';
  static const String forgotPassword = 'Forgot Password?';

  // Profile
  static const String myProfile     = 'My Profile';
  static const String orderHistory  = 'Order History';
  static const String settings      = 'Settings';
  static const String logout        = 'Logout';
  static const String darkMode      = 'Dark Mode';
  static const String notifications = 'Notifications';
}
