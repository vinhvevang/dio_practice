import 'package:flutter_app_simple/feature/product/data/model/model.dart';
import 'package:flutter_app_simple/feature/product/domain/entity/product_entity.dart';
import 'package:flutter_app_simple/feature/product/domain/entity/product_payload.dart';
import 'package:flutter_app_simple/feature/product/domain/repository/product_repository.dart';

class ProductUseCase{
  final ProductRepository _repository;
  ProductUseCase(this._repository);

  Future<ProductResult> getProduct({required int page, int limit = 10}){
    return _repository.getProducts(page: page, limit: limit);
  }
  Future<Product> createProduct (ProductPayload payload) => _repository.createProduct(payload);
}