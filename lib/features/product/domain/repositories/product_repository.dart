
import 'package:flutter_app/features/product/domain/entities/product_result.dart';

/// Chỉ còn đúng 1 việc: lấy danh sách sản phẩm (có phân trang) để hiển thị.
abstract class ProductRepository {
  Future<ProductResult> getProducts({required int page, int limit = 10});
}
