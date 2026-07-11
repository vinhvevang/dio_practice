import 'package:flutter_app/features/login/presentation/bindings/login_binding.dart';
import 'package:flutter_app/features/login/presentation/pages/login_page.dart';
import 'package:flutter_app/features/product/presentation/bindings/home_binding.dart';
import 'package:flutter_app/features/product/presentation/pages/home_page.dart';
import 'package:flutter_app/routes/app_routes.dart';
import 'package:get/get.dart';


abstract class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
  ];
}
