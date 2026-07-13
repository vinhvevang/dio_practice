
import 'package:flutter_app/features/login/data/repositories/auth_repository_impl.dart';
import 'package:flutter_app/features/login/domain/repositories/auth_repository.dart';
import 'package:flutter_app/features/login/domain/usecases/auth_usecase.dart';
import 'package:flutter_app/features/product/data/repositories/product_repository_impl.dart';
import 'package:flutter_app/features/product/domain/repositories/product_repository.dart';
import 'package:flutter_app/features/product/domain/usecases/product_usecase.dart';
import 'package:get/get.dart';

/// Đăng ký toàn app (chạy 1 lần lúc khởi động, trước khi vào bất kỳ route
/// nào) - bản rút gọn chỉ còn 2 feature: đăng nhập (Auth) và hiển thị sản
/// phẩm (Product). Đã bỏ Category/Cart vì bản này không còn CRUD.
class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl(), fenix: true);
    Get.lazyPut<ProductRepository>(() => ProductRepositoryImpl(), fenix: true);

    Get.lazyPut(() => AuthUseCase(Get.find<AuthRepository>()), fenix: true);
    Get.lazyPut(() => ProductUseCase(Get.find<ProductRepository>()), fenix: true);
  }
}
