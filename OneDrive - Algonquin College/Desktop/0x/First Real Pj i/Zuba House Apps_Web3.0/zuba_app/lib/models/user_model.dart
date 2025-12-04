class UserModel {
  final String id;
  final String name;
  final String email;
  final String? avatar;
  final String? phone;
  final String role;
  final String status;
  final bool isVerified;
  final DateTime? createdAt;
  final List<AddressModel>? addresses;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
    this.phone,
    this.role = 'USER',
    this.status = 'Active',
    this.isVerified = false,
    this.createdAt,
    this.addresses,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      avatar: _parseAvatar(json['avatar']),
      phone: json['mobile'] ?? json['phone'],
      role: json['role'] ?? 'USER',
      status: json['status'] ?? 'Active',
      isVerified: json['verify_email'] ?? json['isVerified'] ?? json['verified'] ?? false,
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt']) 
          : null,
      addresses: json['addresses'] != null
          ? (json['addresses'] as List)
              .map((a) => AddressModel.fromJson(a))
              .toList()
          : null,
    );
  }

  static String? _parseAvatar(dynamic avatar) {
    if (avatar == null) return null;
    if (avatar is String) return avatar;
    if (avatar is List && avatar.isNotEmpty) return avatar.first;
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'avatar': avatar,
      'phone': phone,
      'role': role,
      'status': status,
      'verify_email': isVerified,
    };
  }

  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  bool get isAdmin => role.toUpperCase() == 'ADMIN';
  bool get isActive => status.toLowerCase() == 'active';

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatar,
    String? phone,
    String? role,
    String? status,
    bool? isVerified,
    List<AddressModel>? addresses,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      status: status ?? this.status,
      isVerified: isVerified ?? this.isVerified,
      addresses: addresses ?? this.addresses,
    );
  }

  @override
  String toString() => 'UserModel(id: $id, name: $name, email: $email)';
}

class AddressModel {
  final String? id;
  final String fullName;
  final String phone;
  final String addressLine1;
  final String? addressLine2;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final bool isDefault;

  AddressModel({
    this.id,
    required this.fullName,
    required this.phone,
    required this.addressLine1,
    this.addressLine2,
    required this.city,
    required this.state,
    required this.postalCode,
    this.country = 'United States',
    this.isDefault = false,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['_id'] ?? json['id'],
      fullName: json['fullName'] ?? json['name'] ?? '',
      phone: json['phone'] ?? json['mobile'] ?? '',
      addressLine1: json['addressLine1'] ?? json['street'] ?? json['address'] ?? '',
      addressLine2: json['addressLine2'],
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      postalCode: json['postalCode'] ?? json['zipCode'] ?? json['pincode'] ?? '',
      country: json['country'] ?? 'United States',
      isDefault: json['isDefault'] ?? json['default'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) '_id': id,
      'fullName': fullName,
      'phone': phone,
      'addressLine1': addressLine1,
      'addressLine2': addressLine2,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
      'isDefault': isDefault,
    };
  }

  String get formattedAddress {
    final parts = [
      addressLine1,
      if (addressLine2 != null && addressLine2!.isNotEmpty) addressLine2,
      '$city, $state $postalCode',
      country,
    ];
    return parts.join('\n');
  }

  String get shortAddress => '$city, $state';

  AddressModel copyWith({
    String? id,
    String? fullName,
    String? phone,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    bool? isDefault,
  }) {
    return AddressModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
