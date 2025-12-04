import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/product_model.dart';

class WishlistProvider extends ChangeNotifier {
  List<ProductModel> _items = [];
  Set<String> _wishlistIds = {};
  bool _isLoading = false;

  List<ProductModel> get items => _items;
  Set<String> get wishlistIds => _wishlistIds;
  bool get isLoading => _isLoading;
  int get itemCount => _items.length;
  bool get isEmpty => _items.isEmpty;

  WishlistProvider() {
    _loadFromStorage();
  }

  Future<void> _loadFromStorage() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final wishlistData = prefs.getString('wishlist');
      final wishlistIdsData = prefs.getStringList('wishlist_ids');

      if (wishlistData != null) {
        final List<dynamic> decoded = json.decode(wishlistData);
        _items = decoded.map((item) => ProductModel.fromJson(item)).toList();
      }

      if (wishlistIdsData != null) {
        _wishlistIds = wishlistIdsData.toSet();
      }
    } catch (e) {
      debugPrint('Error loading wishlist: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveToStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final wishlistData = json.encode(_items.map((p) => p.toJson()).toList());
      await prefs.setString('wishlist', wishlistData);
      await prefs.setStringList('wishlist_ids', _wishlistIds.toList());
    } catch (e) {
      debugPrint('Error saving wishlist: $e');
    }
  }

  bool isInWishlist(String productId) {
    return _wishlistIds.contains(productId);
  }

  Future<void> toggleWishlist(ProductModel product) async {
    if (isInWishlist(product.id)) {
      await removeFromWishlist(product.id);
    } else {
      await addToWishlist(product);
    }
  }

  Future<void> addToWishlist(ProductModel product) async {
    if (_wishlistIds.contains(product.id)) return;

    _items.add(product);
    _wishlistIds.add(product.id);
    notifyListeners();

    await _saveToStorage();
  }

  Future<void> removeFromWishlist(String productId) async {
    _items.removeWhere((p) => p.id == productId);
    _wishlistIds.remove(productId);
    notifyListeners();

    await _saveToStorage();
  }

  Future<void> clearWishlist() async {
    _items.clear();
    _wishlistIds.clear();
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('wishlist');
    await prefs.remove('wishlist_ids');
  }
}

