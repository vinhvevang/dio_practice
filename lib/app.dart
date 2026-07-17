import 'package:flutter/material.dart';
import 'package:flutter_app_simple/core/bindings/app_bindings.dart';

import 'package:flutter_app_simple/routes/app_pages.dart';
import 'package:flutter_app_simple/routes/app_route.dart';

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