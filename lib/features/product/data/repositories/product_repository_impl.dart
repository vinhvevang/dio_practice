import 'package:dio/dio.dart';
import 'package:flutter_app/core/network/api_client.dart';
import 'package:flutter_app/core/network/dio_error_mapper.dart';
import 'package:flutter_app/features/product/data/models/product_model.dart';
import 'package:flutter_app/features/product/domain/entities/product_result.dart';
import 'package:flutter_app/features/product/domain/repositories/product_repository.dart';


/// Bản rút gọn: CHỈ còn đọc danh sách sản phẩm (GET /products). Các thao tác
/// tạo/sửa/xóa sản phẩm đã được lược bỏ khỏi bản này.
class ProductRepositoryImpl implements ProductRepository {
  Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    throw Exception('Dữ liệu sản phẩm trả về không đúng định dạng');
  }

  List<Product> _extractProducts(dynamic raw) {
    dynamic node = raw;

    if (node is Map && node.containsKey('data')) {
      node = node['data'];
    }

    if (node == null) return <Product>[];
    if (node is! List) {
      node = [node];
    }

    return node
        .whereType<Map>()
        .map((item) => Product.fromJson(_asMap(item)))
        .toList();
  }

  @override
  Future<ProductResult> getProducts({required int page, int limit = 10}) async {
    try {
      final response = await ApiClient.dio.get(
        '/products',
        queryParameters: {'page': page, 'limit': limit},
      );
      final products = _extractProducts(response.data);
      final paging = response.data is Map ? response.data['paging'] : null;
      final pagingMap = paging is Map ? paging : <String, dynamic>{};
      final rawCount = pagingMap['count'];
      final int? count =
          rawCount is num && rawCount > 0 ? rawCount.toInt() : null;

      return ProductResult(
        products: products,
        page: pagingMap['page'] is int ? pagingMap['page'] as int : page,
        limit: pagingMap['limit'] is int ? pagingMap['limit'] as int : limit,
        count: count,
      );
    } on DioException catch (e) {
      throw Exception(dioErrorMessage(e, 'Tải danh sách sản phẩm thất bại'));
    }
  }
}
