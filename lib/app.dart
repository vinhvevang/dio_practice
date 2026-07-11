import 'package:flutter/material.dart';
import 'package:flutter_app/core/bindings/app_binding.dart';
import 'package:flutter_app/routes/app_pages.dart';
import 'package:flutter_app/routes/app_routes.dart';
import 'package:get/get.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SDS Mobile',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      initialBinding: AppBinding(),
      initialRoute: AppRoutes.login,
      getPages: AppPages.pages,
    );
  }
}