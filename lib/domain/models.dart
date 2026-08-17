class User {
  final String id;
  final String email;
  final String name;
  final String role; // 'MANAGER' | 'WORKER'
  final String? businessId;
  final Map<String, dynamic> permissions;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.businessId,
    this.permissions = const {},
  });

  /// Build from the decoded JWT access-token payload.
  factory User.fromJwt(Map<String, dynamic> p) {
    final first = (p['firstName'] ?? '').toString();
    final last = (p['lastName'] ?? '').toString();
    final name = '$first $last'.trim();
    return User(
      id: p['sub']?.toString() ?? '',
      email: p['email']?.toString() ?? '',
      name: name.isEmpty ? p['email']?.toString() ?? '' : name,
      role: (p['role'] ?? '').toString().toUpperCase(),
      businessId: p['businessId']?.toString(),
      permissions: p['permissions'] is Map
          ? Map<String, dynamic>.from(p['permissions'] as Map)
          : const {},
    );
  }

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id']?.toString() ?? '',
        email: json['email']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
        role: (json['role'] ?? 'WORKER').toString().toUpperCase(),
        businessId: json['businessId']?.toString(),
        permissions: json['permissions'] is Map
            ? Map<String, dynamic>.from(json['permissions'] as Map)
            : const {},
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'name': name,
        'role': role,
        'businessId': businessId,
        'permissions': permissions,
      };

  bool get isManager => role == 'MANAGER';
}

class Product {
  final String id;
  final String name;
  final String? sku;
  final String? unit;
  final num quantity;
  final num? buyingPrice;
  final num? sellingPrice;
  final num? lowStockThreshold;
  final bool lowStock;

  Product({
    required this.id,
    required this.name,
    this.sku,
    this.unit,
    this.quantity = 0,
    this.buyingPrice,
    this.sellingPrice,
    this.lowStockThreshold,
    this.lowStock = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    num? toNum(dynamic v) {
      if (v == null) return null;
      if (v is num) return v;
      return num.tryParse(v.toString());
    }

    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      sku: json['sku']?.toString(),
      unit: json['unit']?.toString() ?? 'pcs',
      quantity: toNum(json['quantity']) ?? 0,
      buyingPrice: toNum(json['buyingPrice']),
      sellingPrice: toNum(json['sellingPrice']),
      lowStockThreshold: toNum(json['lowStockThreshold']),
      lowStock: json['lowStock'] == true,
    );
  }
}
