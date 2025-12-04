import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../models/user_model.dart';
import '../services/order_service.dart';

class OrderProvider extends ChangeNotifier {
  final OrderService _orderService = OrderService();

  List<OrderModel> _orders = [];
  OrderModel? _selectedOrder;
  bool _isLoading = false;
  String? _errorMessage;

  List<OrderModel> get orders => _orders;
  OrderModel? get selectedOrder => _selectedOrder;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<OrderModel> get pendingOrders =>
      _orders.where((o) => o.status == OrderStatus.pending).toList();

  List<OrderModel> get processingOrders =>
      _orders.where((o) => o.status == OrderStatus.processing || 
                          o.status == OrderStatus.confirmed ||
                          o.status == OrderStatus.shipped).toList();

  List<OrderModel> get completedOrders =>
      _orders.where((o) => o.status == OrderStatus.delivered).toList();

  List<OrderModel> get cancelledOrders =>
      _orders.where((o) => o.status == OrderStatus.cancelled || 
                          o.status == OrderStatus.refunded).toList();

  Future<void> loadOrders() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _orders = await _orderService.getUserOrders();
      // Sort by date (newest first)
      _orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      _errorMessage = 'Failed to load orders';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadOrderDetails(String orderId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedOrder = await _orderService.getOrderById(orderId);
    } catch (e) {
      _errorMessage = 'Failed to load order details';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<Map<String, dynamic>> createOrder({
    required List<Map<String, dynamic>> products,
    required AddressModel shippingAddress,
    required String paymentMethod,
    String? couponCode,
    String? notes,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _orderService.createOrder(
        products: products,
        shippingAddress: shippingAddress,
        paymentMethod: paymentMethod,
        couponCode: couponCode,
        notes: notes,
      );

      if (result['success'] == true) {
        // Reload orders
        await loadOrders();
      } else {
        _errorMessage = result['message'];
      }

      _isLoading = false;
      notifyListeners();
      return result;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to create order';
      notifyListeners();
      return {'success': false, 'message': _errorMessage};
    }
  }

  Future<bool> cancelOrder(String orderId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final success = await _orderService.cancelOrder(orderId);
      
      if (success) {
        // Update local state
        final index = _orders.indexWhere((o) => o.id == orderId);
        if (index != -1) {
          _orders[index] = _orders[index].copyWith(status: OrderStatus.cancelled);
        }
        if (_selectedOrder?.id == orderId) {
          _selectedOrder = _selectedOrder?.copyWith(status: OrderStatus.cancelled);
        }
      }

      _isLoading = false;
      notifyListeners();
      return success;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to cancel order';
      notifyListeners();
      return false;
    }
  }

  void clearSelectedOrder() {
    _selectedOrder = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

