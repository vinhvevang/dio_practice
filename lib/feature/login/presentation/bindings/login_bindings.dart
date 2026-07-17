import 'package:flutter_app_simple/feature/login/presentation/controller/login_controller.dart';
import 'package:get/get.dart';


class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
    // TODO: implement dependencies
  }
}