import 'package:flutter/foundation.dart';
import '../models/cart_model.dart';
import '../models/product_model.dart';
import '../services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  final CartService _cartService = CartService();
  
  CartModel _cart = CartModel.empty();
  bool _isLoading = false;
  String? _errorMessage;

  CartModel get cart => _cart;
  List<CartItemModel> get items => _cart.items;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  
  int get itemCount => _cart.itemCount;
  bool get isEmpty => _cart.isEmpty;
  bool get isNotEmpty => _cart.isNotEmpty;
  double get subtotal => _cart.calculatedSubtotal;
  double get total => _cart.total;

  Future<void> loadCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      final cart = await _cartService.getCart();
      if (cart != null) {
        _cart = cart;
      }
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to load cart';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addToCart({
    required ProductModel product,
    int quantity = 1,
    String? variationId,
    Map<String, String>? selectedAttributes,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final success = await _cartService.addToCart(
        productId: product.id,
        quantity: quantity,
        price: product.displayPrice,
        productName: product.name,
        productImage: product.images.isNotEmpty ? product.images.first : null,
        variationId: variationId,
        selectedAttributes: selectedAttributes,
      );

      if (success) {
        await loadCart(); // Refresh cart
        return true;
      } else {
        _errorMessage = 'Failed to add item to cart';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to add item to cart';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateQuantity(String itemId, int quantity) async {
    if (quantity < 1) return removeItem(itemId);

    _isLoading = true;
    notifyListeners();

    try {
      final success = await _cartService.updateQuantity(itemId, quantity);
      
      if (success) {
        // Update locally for immediate feedback
        final index = _cart.items.indexWhere((item) => item.id == itemId);
        if (index != -1) {
          final updatedItems = List<CartItemModel>.from(_cart.items);
          updatedItems[index] = updatedItems[index].copyWith(quantity: quantity);
          _cart = _cart.copyWith(items: updatedItems);
        }
        
        // Then refresh from server
        await loadCart();
        return true;
      } else {
        _errorMessage = 'Failed to update quantity';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to update quantity';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> removeItem(String itemId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final success = await _cartService.removeItem(itemId);
      
      if (success) {
        // Remove locally for immediate feedback
        final updatedItems = _cart.items.where((item) => item.id != itemId).toList();
        _cart = _cart.copyWith(items: updatedItems);
        
        // Then refresh from server
        await loadCart();
        return true;
      } else {
        _errorMessage = 'Failed to remove item';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to remove item';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> clearCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      final success = await _cartService.clearCart();
      
      if (success) {
        _cart = CartModel.empty();
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Failed to clear cart';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Failed to clear cart';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

