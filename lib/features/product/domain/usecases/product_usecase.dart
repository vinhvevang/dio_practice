

import 'package:flutter_app/features/product/domain/entities/product_result.dart';
import 'package:flutter_app/features/product/domain/repositories/product_repository.dart';

class ProductUseCase {
  final ProductRepository _repository;

  ProductUseCase(this._repository);

  Future<ProductResult> getProducts({required int page, int limit = 10}) {
    return _repository.getProducts(page: page, limit: limit);
  }
}
