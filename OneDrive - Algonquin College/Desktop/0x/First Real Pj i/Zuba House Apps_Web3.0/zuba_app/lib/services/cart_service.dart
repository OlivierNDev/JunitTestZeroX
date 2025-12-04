import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/cart_model.dart';

class CartService {
  final ApiClient _apiClient = ApiClient();

  Future<CartModel?> getCart() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.getCart);
      
      if (response.statusCode == 200) {
        final data = response.data;
        
        if (data['success'] == true && data['data'] != null) {
          // If data is a list (multiple cart items), wrap it
          if (data['data'] is List) {
            return CartModel(
              id: '',
              items: (data['data'] as List)
                  .map((item) => CartItemModel.fromJson(item))
                  .toList(),
              subtotal: 0,
              total: 0,
            );
          }
          return CartModel.fromJson(data['data']);
        } else if (data['cart'] != null) {
          return CartModel.fromJson(data['cart']);
        }
      }
      return CartModel.empty();
    } catch (e) {
      print('Error getting cart: $e');
      return CartModel.empty();
    }
  }

  Future<bool> addToCart({
    required String productId,
    required int quantity,
    required double price,
    String? productName,
    String? productImage,
    String? variationId,
    Map<String, String>? selectedAttributes,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.addToCart,
        data: {
          'productId': productId,
          'quantity': quantity,
          'price': price,
          'productTitle': productName,
          'image': productImage,
          if (variationId != null) 'variationId': variationId,
          if (selectedAttributes != null) 'selectedAttributes': selectedAttributes,
        },
      );
      
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('Error adding to cart: $e');
      return false;
    }
  }

  Future<bool> updateQuantity(String itemId, int quantity) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.updateCartQty,
        data: {
          'id': itemId,
          'quantity': quantity,
        },
      );
      
      return response.statusCode == 200;
    } catch (e) {
      print('Error updating quantity: $e');
      return false;
    }
  }

  Future<bool> removeItem(String itemId) async {
    try {
      final response = await _apiClient.delete(
        ApiEndpoints.deleteCartItem(itemId),
      );
      
      return response.statusCode == 200;
    } catch (e) {
      print('Error removing item: $e');
      return false;
    }
  }

  Future<bool> clearCart() async {
    try {
      // Get current cart items and remove each one
      final cart = await getCart();
      if (cart == null) return true;

      for (final item in cart.items) {
        await removeItem(item.id);
      }
      
      return true;
    } catch (e) {
      print('Error clearing cart: $e');
      return false;
    }
  }
}
