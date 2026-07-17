import 'package:flutter/cupertino.dart';
import 'package:flutter_app_simple/core/storages/token_storage.dart';
import 'package:flutter_app_simple/feature/login/domain/usecase/auth_usecase.dart';
import 'package:flutter_app_simple/routes/app_route.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class LoginController extends GetxController{
       final AuthUseCase _authUseCase = Get.find<AuthUseCase>();
  final formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final usernameFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final authError = ''.obs;
  final hasSubmittedOnce = false.obs;

   Future<void> login() async {
    authError.value = '';
    hasSubmittedOnce.value = true;
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }
    
    isLoading.value = true;
  // if(username == "demo" && password == "123456"){
  //   Get.offAllNamed(AppRoutes.home);
  // } else{
  //   isLoading.value = false;
  //   Get.snackbar("error", "Sai thong tin");
  // }
    try {
      final token = await _authUseCase.login(
        username: username,
        password: password,
      );

      await TokenStorage.saveToken(token);
      await TokenStorage.saveCredentials(username: username, password: password);
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      authError.value = e.toString().replaceAll('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }
  void logout(){
    Get.offAllNamed(AppRoutes.login);
  }
  void togglePasswordVisibility(){
    obscurePassword.value = !obscurePassword.value;
  }

  void clearAuthError(){
    if(authError.isEmpty){
      authError.value = '';
    }
  }
}