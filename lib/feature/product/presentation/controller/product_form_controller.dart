import 'package:flutter/material.dart';
import 'package:flutter_app_simple/core/widgets/app_message_dialog.dart';
import 'package:flutter_app_simple/feature/product/data/model/model.dart';
import 'package:flutter_app_simple/feature/product/domain/entity/product_payload.dart';
import 'package:flutter_app_simple/feature/product/domain/usecase/product_usecase.dart';
import 'package:get/get.dart';

/* category later */
class ProductFormController extends GetxController {
  final _useCase = Get.find<ProductUseCase>();
  // final categoryController = Get.find
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final codeController = TextEditingController();
  final priceController = TextEditingController();
  final stockController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageController = TextEditingController();

  final nameFocusNode = FocusNode();
  final codeFocusNode = FocusNode();
  final priceFocusNode = FocusNode();
  final stockFocusNode = FocusNode();
  final descriptionFocusNode = FocusNode();
  final imageFocusNode = FocusNode();

  final imageUrl = ''.obs;
  // final select

  final isLoading = false.obs;
  final fieldError = ''.obs;
  final hasSubmitOnce = false.obs;

  Product? _existingProduct;
  // bool get isEditMode => _existingProduct != null;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    final arguments = Get.arguments;

    if (arguments is Product) {
      _existingProduct = arguments;
      _prefillForm(_existingProduct!);
    }

    imageController.addListener(() {
      imageUrl.value = imageController.text.trim();
    });
  }

  void _prefillForm(Product p) {
    nameController.text = p.name;
    codeController.text = p.code;
    priceController.text = p.price.toStringAsFixed(0);
    stockController.text = p.stock.toString();
    descriptionController.text = p.description;
    imageController.text = p.image;
    imageUrl.value = p.image;

    // selectedCategory.value = _matchInCategoryList(p.category);
  }

  Future<void> submit() async {
    if (isLoading.value) return;
    hasSubmitOnce.value = true;
    if (!formKey.currentState!.validate()) return;

    // category here
    fieldError.value = '';
    isLoading.value = true;

    try {
      final payload = ProductPayload(
        name: nameController.text.trim(),
        code: codeController.text.trim(),
        price: double.parse(priceController.text.trim()),
        stock: int.tryParse(stockController.text.trim()) ?? 0,
        description: descriptionController.text.trim(),
        image: imageController.text.trim(),
      );
      final createProduct = await _useCase.createProduct(payload);
       await showAppMessageDialog(
        title: 'Thanh cong',
        message: 'da tao san pham moi',
        isSuccess: true,
      );
      Get.back(result: createProduct);
     
    } catch (e) {
  fieldError.value = e.toString();
  debugPrint("ERROR: $e");
}
  }
}
