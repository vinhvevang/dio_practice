
import 'package:flutter_app/features/product/domain/entities/product_result.dart';

abstract class ProductRepository {
  Future<ProductResult> getProducts({required int page, int limit = 10});
}
