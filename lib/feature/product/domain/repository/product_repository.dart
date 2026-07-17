

import 'package:flutter_app_simple/feature/product/data/model/model.dart';
import 'package:flutter_app_simple/feature/product/domain/entity/product_entity.dart';
import 'package:flutter_app_simple/feature/product/domain/entity/product_payload.dart';

abstract class ProductRepository {
  Future<ProductResult> getProducts({required int page,int limit = 10});
  Future<Product> createProduct(ProductPayload payload);
}