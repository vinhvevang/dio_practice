import 'package:flutter_app_simple/core/network/api_client.dart';
import 'package:flutter_app_simple/feature/login/data/model/product_model.dart';
import 'package:flutter_app_simple/feature/product/data/mapper/product_payload_mapper.dart';
import 'package:flutter_app_simple/feature/product/data/model/model.dart';
import 'package:flutter_app_simple/feature/product/domain/entity/product_entity.dart';
import 'package:flutter_app_simple/feature/product/domain/entity/product_payload.dart';
import 'package:flutter_app_simple/feature/product/domain/repository/product_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_app_simple/core/network/base_dio_repository.dart';
class ProductRepositoryImpl extends BaseDioRepository implements ProductRepository{

   Map<String,dynamic> _asMap(dynamic value){

      if(value is Map<String,dynamic>) return value;
         if (value is Map) return Map<String, dynamic>.from(value);
    throw Exception('Dữ liệu sản phẩm trả về không đúng định dạng');
    }

    List<Product> _extraProducts(dynamic raw){
      dynamic node = raw;

      if(node is Map && node.containsKey('data')){
        node = node['data'];
      }

      if(node == null) return <Product>[];
      if(node is! List){// sao dung ! v
        node = [node];
      }
      return node.whereType<Map>().map((item)=> Product.fromJson(_asMap(item))).toList();
    }
  @override
  Future<ProductResult> getProducts({required int page, int limit = 100})  async{
    try{
      final Response<dynamic> response = await ApiClient.dio.get(
        '/products', queryParameters: {'page': page,'limit': limit},
      );
      final products = _extraProducts(response.data);
      final paging = response.data is Map ? response.data['paging']: null;
        final pagingMap = paging is Map ? paging : <String, dynamic>{};
      final rawCount = pagingMap['count'];
      final int? count =
          rawCount is num && rawCount > 0 ? rawCount.toInt() : null;

      return ProductResult(
        products: products,
        page: pagingMap['page'] is int ? pagingMap['page']  : page,
        limit: pagingMap['limit'] is int ? pagingMap['limit']  : limit,
        count: count,
      );
      
    }catch(e){
      throw Exception(e);
    }
    // TODO: implement getProducts
   

  }

   @override
  Future<Product> createProduct(ProductPayload payload) {
    return run(() async {
      final response = await dio.post('/products', data: payload.toJson());
      final node = unwrapData(response.data);

      // Trường hợp thường gặp: backend trả về nguyên object sản phẩm vừa tạo.
      if (node is Map || node is List) {
        return ProductModel.fromJson(_extractSingleProductMap(node))
            .toEntity();

            // .copyWith(category: payload.category);
      }

      
      if (node is num) {
        final now = DateTime.now().toIso8601String();
       return Product(
          id: node.toInt(),
          status: 1,
          createdAt: now,
          updatedAt: now,
          name: payload.name,
          code: payload.code,
          price: payload.price,
          stock: payload.stock,
          description: payload.description,
          image: payload.image,
        );
      }

      throw Exception('Không lấy được dữ liệu sản phẩm vừa tạo');
    }, fallbackMessage: 'Tạo sản phẩm thất bại');
  }

  Map<String, dynamic> _extractSingleProductMap(dynamic raw) {
    final node = unwrapData(raw);
    if (node is List) {
      if (node.isEmpty) {
        throw Exception('Server không trả về dữ liệu sản phẩm');
      }
      return asStringKeyedMap(node.first);
    }
    return asStringKeyedMap(node);
  }

}