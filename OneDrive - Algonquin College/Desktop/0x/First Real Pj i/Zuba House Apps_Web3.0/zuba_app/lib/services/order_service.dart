import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/order_model.dart';
import '../models/user_model.dart';

class OrderService {
  final ApiClient _apiClient = ApiClient();

  Future<List<OrderModel>> getUserOrders() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.getUserOrders);
      
      if (response.statusCode == 200) {
        final data = response.data;
        List<dynamic> ordersList;
        
        if (data['success'] == true && data['data'] != null) {
          ordersList = data['data'];
        } else if (data['orders'] != null) {
          ordersList = data['orders'];
        } else if (data is List) {
          ordersList = data;
        } else {
          return [];
        }
        
        return ordersList
            .map((json) => OrderModel.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error fetching orders: $e');
      return [];
    }
  }

  Future<OrderModel?> getOrderById(String orderId) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.getOrder(orderId));
      
      if (response.statusCode == 200) {
        final data = response.data;
        Map<String, dynamic>? orderData;
        
        if (data['success'] == true && data['data'] != null) {
          orderData = data['data'];
        } else if (data['order'] != null) {
          orderData = data['order'];
        } else if (data['_id'] != null) {
          orderData = data;
        }
        
        if (orderData != null) {
          return OrderModel.fromJson(orderData);
        }
      }
      return null;
    } catch (e) {
      print('Error fetching order: $e');
      return null;
    }
  }

  Future<Map<String, dynamic>> createOrder({
    required List<Map<String, dynamic>> products,
    required AddressModel shippingAddress,
    required String paymentMethod,
    String? couponCode,
    String? notes,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.createOrder,
        data: {
          'products': products,
          'shippingAddress': shippingAddress.toJson(),
          'paymentMethod': paymentMethod,
          if (couponCode != null) 'couponCode': couponCode,
          if (notes != null) 'orderNotes': notes,
        },
      );
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'order': response.data['order'] ?? response.data['data'],
          'message': response.data['message'] ?? 'Order placed successfully',
        };
      }
      
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to create order',
      };
    } catch (e) {
      print('Error creating order: $e');
      return {
        'success': false,
        'message': 'Error creating order: $e',
      };
    }
  }

  Future<bool> cancelOrder(String orderId) async {
    try {
      final response = await _apiClient.put(
        '/api/order/$orderId/cancel',
      );
      
      return response.statusCode == 200;
    } catch (e) {
      print('Error cancelling order: $e');
      return false;
    }
  }
}

