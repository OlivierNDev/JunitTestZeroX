import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/category_model.dart';

class CategoryService {
  final ApiClient _apiClient = ApiClient();

  Future<List<CategoryModel>> getAllCategories() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.getAllCategories);
      
      if (response.statusCode == 200) {
        final data = response.data;
        List<dynamic> categoriesList;
        
        if (data is List) {
          categoriesList = data;
        } else if (data is Map && data['data'] != null) {
          categoriesList = data['data'];
        } else if (data is Map && data['categories'] != null) {
          categoriesList = data['categories'];
        } else {
          return [];
        }
        
        return categoriesList
            .map((json) => CategoryModel.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }

  Future<CategoryModel?> getCategoryById(String id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.getCategory(id));
      
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map) {
          final categoryData = data['data'] ?? data['category'] ?? data;
          return CategoryModel.fromJson(categoryData);
        }
      }
      return null;
    } catch (e) {
      print('Error fetching category: $e');
      return null;
    }
  }

  Future<List<CategoryModel>> getSubcategories(String parentId) async {
    try {
      final categories = await getAllCategories();
      return categories.where((c) => c.parentId == parentId).toList();
    } catch (e) {
      print('Error fetching subcategories: $e');
      return [];
    }
  }
}

