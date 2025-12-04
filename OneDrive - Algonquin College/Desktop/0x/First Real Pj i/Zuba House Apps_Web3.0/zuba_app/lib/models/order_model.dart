import 'cart_model.dart';
import 'user_model.dart';

enum OrderStatus {
  pending,
  confirmed,
  processing,
  shipped,
  delivered,
  cancelled,
  refunded;

  static OrderStatus fromString(String status) {
    return OrderStatus.values.firstWhere(
      (e) => e.name.toLowerCase() == status.toLowerCase(),
      orElse: () => OrderStatus.pending,
    );
  }

  String get displayName {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
      case OrderStatus.refunded:
        return 'Refunded';
    }
  }

  bool get canCancel => this == OrderStatus.pending || this == OrderStatus.confirmed;
  bool get isCompleted => this == OrderStatus.delivered;
  bool get isCancelled => this == OrderStatus.cancelled || this == OrderStatus.refunded;
}

class OrderModel {
  final String id;
  final String orderNumber;
  final String? userId;
  final List<CartItemModel> items;
  final AddressModel? shippingAddress;
  final AddressModel? billingAddress;
  final double subtotal;
  final double? discount;
  final double shipping;
  final double tax;
  final double total;
  final OrderStatus status;
  final String paymentMethod;
  final String? paymentStatus;
  final String? trackingNumber;
  final String? trackingUrl;
  final String? notes;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? deliveredAt;
  final List<OrderStatusHistory>? statusHistory;

  OrderModel({
    required this.id,
    required this.orderNumber,
    this.userId,
    required this.items,
    this.shippingAddress,
    this.billingAddress,
    required this.subtotal,
    this.discount,
    required this.shipping,
    this.tax = 0,
    required this.total,
    required this.status,
    required this.paymentMethod,
    this.paymentStatus,
    this.trackingNumber,
    this.trackingUrl,
    this.notes,
    required this.createdAt,
    this.updatedAt,
    this.deliveredAt,
    this.statusHistory,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final items = (json['products'] ?? json['items'] ?? []) as List;
    
    return OrderModel(
      id: json['_id'] ?? json['id'] ?? '',
      orderNumber: json['orderNumber'] ?? json['orderId'] ?? '#${json['_id']?.substring(0, 8) ?? ''}',
      userId: json['userId'] ?? json['user'],
      items: items.map((item) => CartItemModel.fromJson(item)).toList(),
      shippingAddress: json['shippingAddress'] != null
          ? AddressModel.fromJson(json['shippingAddress'])
          : null,
      billingAddress: json['billingAddress'] != null
          ? AddressModel.fromJson(json['billingAddress'])
          : null,
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      discount: json['discount']?.toDouble(),
      shipping: (json['shippingCost'] ?? json['shipping'] ?? 0).toDouble(),
      tax: (json['tax'] ?? 0).toDouble(),
      total: (json['totalAmount'] ?? json['total'] ?? 0).toDouble(),
      status: OrderStatus.fromString(json['status'] ?? 'pending'),
      paymentMethod: json['paymentMethod'] ?? 'unknown',
      paymentStatus: json['paymentStatus'],
      trackingNumber: json['trackingNumber'],
      trackingUrl: json['trackingUrl'],
      notes: json['notes'] ?? json['orderNotes'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.tryParse(json['updatedAt']) 
          : null,
      deliveredAt: json['deliveredAt'] != null 
          ? DateTime.tryParse(json['deliveredAt']) 
          : null,
      statusHistory: json['statusHistory'] != null
          ? (json['statusHistory'] as List)
              .map((h) => OrderStatusHistory.fromJson(h))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'orderNumber': orderNumber,
      'userId': userId,
      'products': items.map((item) => item.toJson()).toList(),
      'shippingAddress': shippingAddress?.toJson(),
      'billingAddress': billingAddress?.toJson(),
      'subtotal': subtotal,
      'discount': discount,
      'shippingCost': shipping,
      'tax': tax,
      'totalAmount': total,
      'status': status.name,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'trackingNumber': trackingNumber,
      'notes': notes,
    };
  }

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  String get statusDisplayName => status.displayName;

  bool get canCancel => status.canCancel;
  bool get isDelivered => status.isCompleted;
  bool get isCancelled => status.isCancelled;

  OrderModel copyWith({
    String? id,
    String? orderNumber,
    String? userId,
    List<CartItemModel>? items,
    AddressModel? shippingAddress,
    AddressModel? billingAddress,
    double? subtotal,
    double? discount,
    double? shipping,
    double? tax,
    double? total,
    OrderStatus? status,
    String? paymentMethod,
    String? paymentStatus,
    String? trackingNumber,
    String? trackingUrl,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deliveredAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      billingAddress: billingAddress ?? this.billingAddress,
      subtotal: subtotal ?? this.subtotal,
      discount: discount ?? this.discount,
      shipping: shipping ?? this.shipping,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      trackingNumber: trackingNumber ?? this.trackingNumber,
      trackingUrl: trackingUrl ?? this.trackingUrl,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
    );
  }
}

class OrderStatusHistory {
  final OrderStatus status;
  final DateTime timestamp;
  final String? note;

  OrderStatusHistory({
    required this.status,
    required this.timestamp,
    this.note,
  });

  factory OrderStatusHistory.fromJson(Map<String, dynamic> json) {
    return OrderStatusHistory(
      status: OrderStatus.fromString(json['status'] ?? 'pending'),
      timestamp: DateTime.tryParse(json['timestamp'] ?? json['date'] ?? '') ?? DateTime.now(),
      note: json['note'] ?? json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status.name,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
    };
  }
}

