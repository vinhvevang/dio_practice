
import 'package:flutter/widgets.dart';
import 'package:flutter_app_simple/app.dart';
import 'package:flutter_app_simple/feature/login/presentation/controller/login_controller.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('appBoxx'); // TokenStorage (đăng nhập) dùng box này
  runApp(const MyApp());
}




