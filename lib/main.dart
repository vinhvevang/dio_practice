import 'package:flutter/material.dart';
import 'package:flutter_app/app.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('appBox'); // TokenStorage (đăng nhập) dùng box này
  runApp(const MyApp());
}
