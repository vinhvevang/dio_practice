
import 'package:flutter_app_simple/feature/login/data/repository_impl/repository_impl.dart';
import 'package:flutter_app_simple/feature/login/domain/repository/auth_repository.dart';
import 'package:flutter_app_simple/feature/login/domain/usecase/auth_usecase.dart';
import 'package:flutter_app_simple/feature/product/data/repository_impl/repo_impl.dart';
import 'package:flutter_app_simple/feature/product/domain/repository/product_repository.dart';
import 'package:flutter_app_simple/feature/product/domain/usecase/product_usecase.dart';
import 'package:get/get.dart';


/// Đăng ký toàn app (chạy 1 lần lúc khởi động, trước khi vào bất kỳ route
/// nào) - chỉ còn 2 feature: đăng nhập (Auth) và sản phẩm (Product).
class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl(), fenix: true);
    Get.lazyPut<ProductRepository>(() => ProductRepositoryImpl(), fenix: true);

    Get.lazyPut(() => AuthUseCase(Get.find<AuthRepository>()), fenix: true);
    Get.lazyPut(() => ProductUseCase(Get.find<ProductRepository>()), fenix: true);
  }
}