import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/product_model.dart';

class ProductService {
  final ApiClient _apiClient = ApiClient();

  Future<List<ProductModel>> getAllProducts({int page = 1, int limit = 20}) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.getAllProducts,
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        List<dynamic> productsList;
        
        if (data['success'] == true) {
          productsList = data['productList'] ?? data['data'] ?? [];
        } else if (data['products'] != null) {
          productsList = data['products'];
        } else if (data is List) {
          productsList = data;
        } else {
          return [];
        }
        
        return productsList
            .map<ProductModel>((json) => ProductModel.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error fetching products: $e');
      return [];
    }
  }

  Future<List<ProductModel>> getFeaturedProducts() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.getAllFeaturedProducts);
      
      if (response.statusCode == 200) {
        final data = response.data;
        List<dynamic> productsList;
        
        if (data['success'] == true) {
          productsList = data['productList'] ?? data['data'] ?? [];
        } else if (data['products'] != null) {
          productsList = data['products'];
        } else if (data is List) {
          productsList = data;
        } else {
          return [];
        }
        
        return productsList
            .map<ProductModel>((json) => ProductModel.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error fetching featured products: $e');
      return [];
    }
  }

  Future<ProductModel?> getProductById(String id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.getProduct(id));
      
      if (response.statusCode == 200) {
        final data = response.data;
        Map<String, dynamic>? productData;
        
        if (data['success'] == true) {
          productData = data['product'] ?? data['data'];
        } else if (data['product'] != null) {
          productData = data['product'];
        } else if (data['_id'] != null) {
          productData = data;
        }
        
        if (productData != null) {
          return ProductModel.fromJson(productData);
        }
      }
      return null;
    } catch (e) {
      print('Error fetching product: $e');
      return null;
    }
  }

  Future<List<ProductModel>> getProductsByCategory(String categoryId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.getAllProductsByCategory(categoryId),
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        List<dynamic> productsList;
        
        if (data['success'] == true) {
          productsList = data['productList'] ?? data['data'] ?? [];
        } else if (data['products'] != null) {
          productsList = data['products'];
        } else if (data is List) {
          productsList = data;
        } else {
          return [];
        }
        
        return productsList
            .map<ProductModel>((json) => ProductModel.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error fetching products by category: $e');
      return [];
    }
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.getAllProducts,
        queryParameters: {
          'search': query,
        },
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        List<dynamic> productsList;
        
        if (data['success'] == true) {
          productsList = data['productList'] ?? data['data'] ?? [];
        } else if (data['products'] != null) {
          productsList = data['products'];
        } else if (data is List) {
          productsList = data;
        } else {
          return [];
        }
        
        return productsList
            .map<ProductModel>((json) => ProductModel.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error searching products: $e');
      return [];
    }
  }
}
