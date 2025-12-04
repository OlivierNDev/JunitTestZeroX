class ApiEndpoints {
  // Health
  static const String health = '/api/health';
  
  // Auth
  static const String register = '/api/user/register';
  static const String verifyEmail = '/api/user/verifyEmail';
  static const String login = '/api/user/login';
  static const String authWithGoogle = '/api/user/authWithGoogle';
  static const String refreshToken = '/api/user/refresh-token';
  static const String logout = '/api/user/logout';
  static const String userDetails = '/api/user/user-details';
  
  // Products
  static const String getAllProducts = '/api/product/getAllProducts';
  static const String getAllFeaturedProducts = '/api/product/getAllFeaturedProducts';
  static String getProduct(String id) => '/api/product/$id';
  static String getAllProductsByCategory(String id) => '/api/product/getAllProductsByCatId/$id';
  
  // Categories
  static const String getAllCategories = '/api/category';
  static String getCategory(String id) => '/api/category/$id';
  
  // Cart
  static const String addToCart = '/api/cart/add';
  static const String getCart = '/api/cart/get';
  static const String updateCartQty = '/api/cart/update-qty';
  static String deleteCartItem(String id) => '/api/cart/delete-cart-item/$id';
  static String emptyCart(String id) => '/api/cart/emptyCart/$id';
  
  // Orders
  static const String createOrder = '/api/order/create';
  static const String getUserOrders = '/api/order/getUserOrders';
  static String getOrder(String id) => '/api/order/$id';
}
