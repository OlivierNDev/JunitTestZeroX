import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import '../services/product_service.dart';
import '../services/category_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();
  final CategoryService _categoryService = CategoryService();

  // Products
  List<ProductModel> _products = [];
  List<ProductModel> _featuredProducts = [];
  List<ProductModel> _searchResults = [];
  ProductModel? _selectedProduct;
  
  // Categories
  List<CategoryModel> _categories = [];
  CategoryModel? _selectedCategory;

  // Pagination
  int _currentPage = 1;
  bool _hasMore = true;
  
  // State
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _isSearching = false;
  String? _errorMessage;
  String _searchQuery = '';

  // Getters
  List<ProductModel> get products => _products;
  List<ProductModel> get featuredProducts => _featuredProducts;
  List<ProductModel> get searchResults => _searchResults;
  ProductModel? get selectedProduct => _selectedProduct;
  
  List<CategoryModel> get categories => _categories;
  CategoryModel? get selectedCategory => _selectedCategory;
  
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get isSearching => _isSearching;
  bool get hasMore => _hasMore;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  // Initialize data
  Future<void> init() async {
    await Future.wait([
      loadCategories(),
      loadProducts(),
      loadFeaturedProducts(),
    ]);
  }

  // Categories
  Future<void> loadCategories() async {
    try {
      final categories = await _categoryService.getAllCategories();
      _categories = categories;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading categories: $e');
    }
  }

  void selectCategory(CategoryModel? category) {
    _selectedCategory = category;
    notifyListeners();
    
    if (category != null) {
      loadProductsByCategory(category.id);
    } else {
      loadProducts(refresh: true);
    }
  }

  // Products
  Future<void> loadProducts({bool refresh = false}) async {
    if (_isLoading) return;

    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final products = await _productService.getAllProducts(
        page: _currentPage,
      );
      
      if (refresh) {
        _products = products;
      } else {
        _products.addAll(products);
      }
      
      _hasMore = products.isNotEmpty;
      _currentPage++;
    } catch (e) {
      _errorMessage = 'Failed to load products';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadMoreProducts() async {
    if (_isLoadingMore || !_hasMore) return;

    _isLoadingMore = true;
    notifyListeners();

    try {
      final products = await _productService.getAllProducts(
        page: _currentPage,
      );
      
      _products.addAll(products);
      _hasMore = products.isNotEmpty;
      _currentPage++;
    } catch (e) {
      // Silent fail for pagination
    }

    _isLoadingMore = false;
    notifyListeners();
  }

  Future<void> loadFeaturedProducts() async {
    try {
      final products = await _productService.getFeaturedProducts();
      _featuredProducts = products;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading featured products: $e');
    }
  }

  Future<void> loadProductsByCategory(String categoryId) async {
    _isLoading = true;
    _errorMessage = null;
    _currentPage = 1;
    notifyListeners();

    try {
      final products = await _productService.getProductsByCategory(categoryId);
      _products = products;
      _hasMore = false; // Categories don't paginate in this implementation
    } catch (e) {
      _errorMessage = 'Failed to load products';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadProductDetails(String productId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final product = await _productService.getProductById(productId);
      _selectedProduct = product;
    } catch (e) {
      _errorMessage = 'Failed to load product details';
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearSelectedProduct() {
    _selectedProduct = null;
    notifyListeners();
  }

  // Search
  Future<void> search(String query) async {
    _searchQuery = query;
    
    if (query.isEmpty) {
      _searchResults = [];
      _isSearching = false;
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    try {
      final results = await _productService.searchProducts(query);
      _searchResults = results;
    } catch (e) {
      _searchResults = [];
    }

    _isSearching = false;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _searchResults = [];
    notifyListeners();
  }

  // Refresh
  Future<void> refresh() async {
    _selectedCategory = null;
    await Future.wait([
      loadProducts(refresh: true),
      loadFeaturedProducts(),
      loadCategories(),
    ]);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

