import 'product_model.dart';

class CartModel {
  final String id;
  final String? userId;
  final List<CartItemModel> items;
  final double subtotal;
  final double? discount;
  final double? shipping;
  final double total;
  final String? couponCode;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  CartModel({
    required this.id,
    this.userId,
    required this.items,
    required this.subtotal,
    this.discount,
    this.shipping,
    required this.total,
    this.couponCode,
    this.createdAt,
    this.updatedAt,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final items = (json['items'] ?? json['products'] ?? []) as List;
    
    return CartModel(
      id: json['_id'] ?? json['id'] ?? '',
      userId: json['userId'] ?? json['user'],
      items: items.map((item) => CartItemModel.fromJson(item)).toList(),
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      discount: json['discount']?.toDouble(),
      shipping: json['shipping']?.toDouble(),
      total: (json['total'] ?? json['subtotal'] ?? 0).toDouble(),
      couponCode: json['couponCode'],
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt']) 
          : null,
      updatedAt: json['updatedAt'] != null 
          ? DateTime.tryParse(json['updatedAt']) 
          : null,
    );
  }

  factory CartModel.empty() {
    return CartModel(
      id: '',
      items: [],
      subtotal: 0,
      total: 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'discount': discount,
      'shipping': shipping,
      'total': total,
      'couponCode': couponCode,
    };
  }

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
  bool get isEmpty => items.isEmpty;
  bool get isNotEmpty => items.isNotEmpty;

  double get calculatedSubtotal {
    return items.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  CartModel copyWith({
    String? id,
    String? userId,
    List<CartItemModel>? items,
    double? subtotal,
    double? discount,
    double? shipping,
    double? total,
    String? couponCode,
  }) {
    return CartModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      discount: discount ?? this.discount,
      shipping: shipping ?? this.shipping,
      total: total ?? this.total,
      couponCode: couponCode ?? this.couponCode,
    );
  }
}

class CartItemModel {
  final String id;
  final String productId;
  final String productName;
  final String? productImage;
  final double price;
  final double? originalPrice;
  final int quantity;
  final String? variationId;
  final Map<String, dynamic>? variation;
  final Map<String, String>? selectedAttributes;
  final ProductModel? product;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.productName,
    this.productImage,
    required this.price,
    this.originalPrice,
    required this.quantity,
    this.variationId,
    this.variation,
    this.selectedAttributes,
    this.product,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    // Handle product reference which might be populated or just an ID
    ProductModel? product;
    String productId = '';
    String productName = '';
    String? productImage;
    
    if (json['productId'] is Map) {
      product = ProductModel.fromJson(json['productId']);
      productId = product.id;
      productName = product.name;
      productImage = product.images.isNotEmpty ? product.images.first : null;
    } else {
      productId = json['productId'] ?? json['product'] ?? '';
      productName = json['productTitle'] ?? json['name'] ?? '';
      productImage = json['image'] ?? json['productImage'];
    }

    return CartItemModel(
      id: json['_id'] ?? json['id'] ?? '',
      productId: productId,
      productName: productName,
      productImage: productImage,
      price: (json['price'] ?? 0).toDouble(),
      originalPrice: json['originalPrice']?.toDouble(),
      quantity: json['quantity'] ?? 1,
      variationId: json['variationId'],
      variation: json['variation'],
      selectedAttributes: json['selectedAttributes'] != null
          ? Map<String, String>.from(json['selectedAttributes'])
          : null,
      product: product,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'productId': productId,
      'productTitle': productName,
      'image': productImage,
      'price': price,
      'originalPrice': originalPrice,
      'quantity': quantity,
      'variationId': variationId,
      'variation': variation,
      'selectedAttributes': selectedAttributes,
    };
  }

  double get subtotal => price * quantity;
  bool get hasDiscount => originalPrice != null && originalPrice! > price;

  String get variationDisplay {
    if (selectedAttributes == null || selectedAttributes!.isEmpty) return '';
    return selectedAttributes!.entries
        .map((e) => '${e.key}: ${e.value}')
        .join(', ');
  }

  CartItemModel copyWith({
    String? id,
    String? productId,
    String? productName,
    String? productImage,
    double? price,
    double? originalPrice,
    int? quantity,
    String? variationId,
    Map<String, dynamic>? variation,
    Map<String, String>? selectedAttributes,
    ProductModel? product,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      quantity: quantity ?? this.quantity,
      variationId: variationId ?? this.variationId,
      variation: variation ?? this.variation,
      selectedAttributes: selectedAttributes ?? this.selectedAttributes,
      product: product ?? this.product,
    );
  }

  @override
  String toString() => 'CartItem($productName x$quantity @ \$$price)';
}
