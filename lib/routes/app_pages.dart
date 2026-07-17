import 'package:flutter_app_simple/feature/login/presentation/pages/login_page.dart';
import 'package:flutter_app_simple/feature/product/presentation/bindings/product_binding.dart';
import 'package:flutter_app_simple/feature/product/presentation/bindings/product_form_binding.dart';
import 'package:flutter_app_simple/feature/product/presentation/pages/home_page.dart';
import 'package:flutter_app_simple/feature/product/presentation/pages/product_form_page.dart';
import 'package:get/get.dart';
import 'package:flutter_app_simple/feature/login/presentation/bindings/login_bindings.dart';

class AppPages  extends GetxController{
   static final pages =[
    GetPage(name: "/login" , page:()=> LoginPage(), binding: LoginBinding()),
    GetPage(name: "/home", page: ()=> HomePage(), binding: HomeBinding()),
    GetPage(name: "/form", page: ()=>ProductFormPage(), binding: ProductFormBinding())
   ];
}       