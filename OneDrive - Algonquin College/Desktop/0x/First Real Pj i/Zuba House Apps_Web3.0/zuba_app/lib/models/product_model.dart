class ProductModel {
  final String id;
  final String name;
  final String? description;
  final String? shortDescription;
  final List<String> images;
  final Map<String, dynamic>? pricing;
  final Map<String, dynamic>? inventory;
  final Map<String, dynamic>? category;
  final String? brand;
  final bool isFeatured;
  final bool isActive;
  final String? productType; // 'simple' or 'variable'
  final double? rating;
  final int? reviewCount;
  final List<Map<String, dynamic>>? attributes;
  final List<Map<String, dynamic>>? variations;
  final DateTime? createdAt;

  ProductModel({
    required this.id,
    required this.name,
    this.description,
    this.shortDescription,
    required this.images,
    this.pricing,
    this.inventory,
    this.category,
    this.brand,
    required this.isFeatured,
    required this.isActive,
    this.productType,
    this.rating,
    this.reviewCount,
    this.attributes,
    this.variations,
    this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'],
      shortDescription: json['shortDescription'],
      images: _parseImages(json['images']),
      pricing: json['pricing'],
      inventory: json['inventory'],
      category: json['category'] is Map ? json['category'] : null,
      brand: json['brand'],
      isFeatured: json['isFeatured'] ?? false,
      isActive: json['isActive'] ?? true,
      productType: json['productType'] ?? 'simple',
      rating: (json['rating'] ?? json['avgRating'])?.toDouble(),
      reviewCount: json['reviewCount'] ?? json['numReviews'],
      attributes: json['attributes'] != null 
          ? List<Map<String, dynamic>>.from(json['attributes']) 
          : null,
      variations: json['variations'] != null 
          ? List<Map<String, dynamic>>.from(json['variations']) 
          : null,
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt']) 
          : null,
    );
  }

  static List<String> _parseImages(dynamic images) {
    if (images == null) return [];
    if (images is List) {
      return images.map((img) {
        if (img is String) return img;
        if (img is Map) return img['url']?.toString() ?? img['src']?.toString() ?? '';
        return '';
      }).where((url) => url.isNotEmpty).toList();
    }
    return [];
  }

  // Computed properties
  double get price => pricing?['basePrice']?.toDouble() ?? 0.0;
  double? get salePrice {
    final sale = pricing?['salePrice'];
    if (sale == null || sale == 0) return null;
    return sale.toDouble();
  }
  
  double get displayPrice => salePrice ?? price;
  
  int get stock => inventory?['stock'] ?? 0;
  bool get inStock => stock > 0 || (inventory?['manageStock'] == false);
  
  String? get categoryName => category?['name'];
  String? get categoryId => category?['_id'] ?? category?['id'];
  
  bool get hasDiscount => salePrice != null && salePrice! < price;
  
  int get discountPercentage {
    if (!hasDiscount || price == 0) return 0;
    return (((price - salePrice!) / price) * 100).round();
  }
  
  bool get isVariable => productType == 'variable';
  bool get hasVariations => variations != null && variations!.isNotEmpty;

  String get priceRange {
    if (!hasVariations) return '\$${displayPrice.toStringAsFixed(2)}';
    
    final prices = variations!
        .map((v) => (v['price'] ?? price).toDouble())
        .toList();
    if (prices.isEmpty) return '\$${displayPrice.toStringAsFixed(2)}';
    
    prices.sort();
    if (prices.first == prices.last) {
      return '\$${prices.first.toStringAsFixed(2)}';
    }
    return '\$${prices.first.toStringAsFixed(2)} - \$${prices.last.toStringAsFixed(2)}';
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'shortDescription': shortDescription,
      'images': images,
      'pricing': pricing,
      'inventory': inventory,
      'category': category,
      'brand': brand,
      'isFeatured': isFeatured,
      'isActive': isActive,
      'productType': productType,
      'rating': rating,
      'reviewCount': reviewCount,
      'attributes': attributes,
      'variations': variations,
    };
  }

  ProductModel copyWith({
    String? id,
    String? name,
    String? description,
    String? shortDescription,
    List<String>? images,
    Map<String, dynamic>? pricing,
    Map<String, dynamic>? inventory,
    Map<String, dynamic>? category,
    String? brand,
    bool? isFeatured,
    bool? isActive,
    String? productType,
    double? rating,
    int? reviewCount,
    List<Map<String, dynamic>>? attributes,
    List<Map<String, dynamic>>? variations,
    DateTime? createdAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      shortDescription: shortDescription ?? this.shortDescription,
      images: images ?? this.images,
      pricing: pricing ?? this.pricing,
      inventory: inventory ?? this.inventory,
      category: category ?? this.category,
      brand: brand ?? this.brand,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      productType: productType ?? this.productType,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      attributes: attributes ?? this.attributes,
      variations: variations ?? this.variations,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() => 'ProductModel(id: $id, name: $name, price: $displayPrice)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

