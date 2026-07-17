import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

Future<bool> showConfirmDialog({
  required String title,
  required String message,
  String confirmLabel = 'Xac nhan',
  String cancelLabel = 'Huy',
  bool isDestructive = true,
}) async {
  final confirmed = await Get.dialog(
    AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Get.back(result: false),
          child: Text(cancelLabel),
        ),
        ElevatedButton(
          onPressed: () => Get.back(result: true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
