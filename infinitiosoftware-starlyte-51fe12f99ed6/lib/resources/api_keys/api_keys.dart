class ApiKeys {
  // static const String baseUrl = "http://192.168.0.143:8080";
   static const String baseUrl = "http://172.20.10.2:8080";
  

  static const String login = "$baseUrl/auth/login";
  static const String signup = "$baseUrl/auth/signup";
  static const String forgetPassword = "$baseUrl/auth/forgot-password";
  static const String forgetPasswordByEmail = "$baseUrl/auth/forgot-password-by-email";

  static const String getUser = "$baseUrl/user/getUser";
  static const String updateUser = "$baseUrl/user/updateUser";

  static const String getParentCategory = "$baseUrl/category/get-parent-level-category";
  static const String getSubCategory = "$baseUrl/category/get-subcategory";

  static const String getRandomProducts = "$baseUrl/products/get-random-products";
  static const String getPagedProducts = "$baseUrl/products/get-products-paginated";
  static const String getPagedSellerProducts = "$baseUrl/products/get-products-by-seller-paginated";
  static const String getProductDetails = "$baseUrl/products/get-product-by-id";
  static const String createProduct = "$baseUrl/products/createProduct";
  static const String updateProduct = "$baseUrl/products/updateProduct";

  static const String uploadProductImage = "$baseUrl/image/upload-multiple-images-product";
  static const String deleteProductImage = "$baseUrl/image/delete-image-by-id";

  static const String getCart = "$baseUrl/cart/getCartByUser";
  static const String addToCart = "$baseUrl/cart/addToCart";
  static const String clearCart = "$baseUrl/cart/clear";
  static const String deleteCart = "$baseUrl/cart/remove";

  static const String getUserOrder = "$baseUrl/order/getOrdersByUser";
  static const String createOrder = "$baseUrl/order/createOrder";
  static const String getSellerOrder = "$baseUrl/order/getOrdersBySeller";
  static const String getOrderById = "$baseUrl/order/get-order-by-id";
  static const String deleteOrderItem = "$baseUrl/order/delete-order-item-by-id";
  static const String changeOrderStatus = "$baseUrl/order/changeOrderStatus";

  static const String getAddress = "$baseUrl/address/getAll";
  static const String createAddress = "$baseUrl/address/save";

  static const String addToFavourite = "$baseUrl/favourites/addFavourite";
  static const String removeFavourite = "$baseUrl/favourites/removeFavourite";
  static const String getFavourite = "$baseUrl/favourites/getFavouritesByUser";

  static const String checkServiceability = "https://apiv2.shiprocket.in/v1/external/courier/serviceability";
  static const String getPickupAddress = "https://apiv2.shiprocket.in/v1/external/settings/company/pickup";

  static const String createShipRocketOrder = "$baseUrl/apiToken/orders";
  static const String getShipRocketToken = "$baseUrl/apiToken/get-api-token";
}
