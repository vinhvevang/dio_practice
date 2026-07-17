import 'package:flutter_app_simple/feature/product/data/model/model.dart';
import 'package:flutter_app_simple/feature/product/domain/usecase/product_usecase.dart';
import 'package:flutter_app_simple/feature/product/presentation/widgets/confirm_dialog.dart';
import 'package:flutter_app_simple/routes/app_route.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final _productUseCase = Get.find<ProductUseCase>();
  final products = <Product>[].obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final hasMore = false.obs;

  int _page = 1;
  static const _limit = 100;
  @override
  void onInit() {
    super.onInit();
    _loadProducts(reset: true);

    // Khi cuộn gần cuối danh sách → tự động tải thêm trang tiếp theo.
  }

  Future<void> logout() async {
    final confirmed = await showConfirmDialog(
      title: "dang xuat",
      message: "ban co chac khong",
      confirmLabel: 'dang xuat',
    );
    if (confirmed) {
      //old project clear token here
      Get.offAllNamed(AppRoutes.login);
    }
  }

  Future<void> _loadProducts({bool reset = false}) async {
    // if (isLoading.value || isLoadingMore.value) return;

    if (reset) {
      isLoading.value = true;
      _page = 1;
    }
    try {
      final result = await _productUseCase.getProduct(
        page: _page,
        limit: _limit,
      );
      if (reset) {
        products.assignAll(result.products);
      } else {
        products.addAll(result.products);
      }
    } catch (e) {
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  Future<void> refresh() => _loadProducts(reset: true);

    void goToAddProduct() async {
    final created = await Get.toNamed(AppRoutes.productForm);
    if (created is Product) {
      prependProduct(created);
    } else if (created == true) {
      refresh();
    }
  }
    void prependProduct(Product product) {
    products.insert(0, product);
    // _applyFilter();
  }
}
