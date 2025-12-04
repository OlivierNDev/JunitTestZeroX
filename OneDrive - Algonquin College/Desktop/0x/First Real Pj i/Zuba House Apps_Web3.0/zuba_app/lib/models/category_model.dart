class CategoryModel {
  final String id;
  final String name;
  final String? image;
  final String? parentId;
  final String? color;
  final int? productCount;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    this.image,
    this.parentId,
    this.color,
    this.productCount,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      image: _parseImage(json['images'] ?? json['image']),
      parentId: json['parentId'] ?? json['parent'],
      color: json['color'],
      productCount: json['productCount'],
      isActive: json['isActive'] ?? true,
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt']) 
          : null,
      updatedAt: json['updatedAt'] != null 
          ? DateTime.tryParse(json['updatedAt']) 
          : null,
    );
  }

  static String? _parseImage(dynamic images) {
    if (images == null) return null;
    if (images is String) return images;
    if (images is List && images.isNotEmpty) {
      final first = images.first;
      if (first is String) return first;
      if (first is Map) return first['url'] ?? first['src'];
    }
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'image': image,
      'parentId': parentId,
      'color': color,
      'productCount': productCount,
      'isActive': isActive,
    };
  }

  @override
  String toString() => 'CategoryModel(id: $id, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CategoryModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

