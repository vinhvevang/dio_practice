import 'package:flutter_app_simple/feature/category/data/models/models.dart';

class Product {
  final int id;
  final int status;
  final String createdAt;
  final String updatedAt;
  final String name;
  final String code;
  final double price;
  final int stock;
  final String description;
  final String image;

  /// Backend trả danh mục dưới dạng OBJECT LỒNG "category": {...} (không phải
  /// field phẳng "category_id") - xác nhận từ dữ liệu thật lấy về từ GET
  /// /products. Nullable vì sản phẩm có thể chưa được gán danh mục.
  // final Category? category;

  Product({
    required this.id,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.code,
    required this.price,
    required this.stock,
    required this.description,
    required this.image,
    // required this.category,
  });

  /// Tiện dùng để so sánh/lọc mà không cần null-check category? mỗi lần.
  // int? get categoryId => category?.id;

 factory Product.fromJson(Map<String, dynamic> json){
    return Product(
      id: json['id'] ?? 0,
      status: json['status'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      name: json['name'] ?? '',
      code: json['code'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      stock: json['stock'] ?? 0,
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      // category: json['category'] is Map
      //     ? Category.fromJson(Map<String, dynamic>.from(json['category']))
      //     : null,
    );
  }
}
