import 'package:flutter/material.dart';
import 'package:flutter_app/core/storage/token_storage.dart';
import 'package:flutter_app/core/widgets/app_message_dialog.dart';
import 'package:flutter_app/core/widgets/confirm_dialog.dart';
import 'package:flutter_app/features/product/data/models/product_model.dart';
import 'package:flutter_app/features/product/domain/usecases/product_usecase.dart';
import 'package:flutter_app/routes/app_routes.dart';
import 'package:get/get.dart';


/// Controller cho màn Home - bản rút gọn CHỈ lo 2 việc: tải danh sách sản
/// phẩm (có phân trang, kéo xuống làm mới, cuộn tới cuối tự tải thêm) và
/// đăng xuất. Đã bỏ giỏ hàng, danh mục, tìm kiếm, lọc giá, thêm/sửa/xóa sản
/// phẩm so với bản đầy đủ.
class HomeController extends GetxController {
  final _productUseCase = Get.find<ProductUseCase>();

  // ─── Danh sách sản phẩm ───────────────────────────────────────
  final products = <Product>[].obs;

  // ─── Trạng thái loading ───────────────────────────────────────
  final isLoading = false.obs; // true khi đang tải trang đầu (reset)
  final isLoadingMore = false.obs; // true khi đang tải thêm (cuộn xuống)
  final hasMore = true.obs; // còn trang tiếp theo để tải hay không

  // ─── Scroll (để biết khi nào cuộn gần tới cuối) ────────────────
  final scrollController = ScrollController();

  int _page = 1;
  static const _limit = 10;

  @override
  void onInit() {
    super.onInit();
    _loadProducts(reset: true);

    // Khi cuộn gần cuối danh sách → tự động tải thêm trang tiếp theo.
    scrollController.addListener(() {
      final pos = scrollController.position;
      if (pos.pixels >= pos.maxScrollExtent - 200) {
        if (!isLoadingMore.value && hasMore.value) {
          _loadProducts();
        }
      }
    });
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  // ─── Tải sản phẩm từ API ───────────────────────────────────────
  Future<void> _loadProducts({bool reset = false}) async {
    if (isLoading.value || isLoadingMore.value) return;

    if (reset) {
      isLoading.value = true;
      _page = 1;
      hasMore.value = true;
    } else {
      isLoadingMore.value = true;
    }

    try {
      final result = await _productUseCase.getProducts(
        page: _page,
        limit: _limit,
      );

      if (reset) {
        products.assignAll(result.products);
      } else {
        products.addAll(result.products);
      }

      // Còn trang tiếp theo nếu trang vừa tải đủ số lượng yêu cầu, và (nếu
      // biết tổng số) vẫn chưa tải hết.
      hasMore.value = result.products.length == _limit &&
          (result.count == null || products.length < result.count!);
      if (hasMore.value) _page++;
    } catch (e) {
      await showAppMessageDialog(
        title: 'Lỗi',
        message: e.toString().replaceAll('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  /// Kéo xuống để làm mới toàn bộ danh sách (RefreshIndicator gọi hàm này).
  Future<void> refresh() => _loadProducts(reset: true);

  // ─── Đăng xuất ────────────────────────────────────────────────
  Future<void> logout() async {
    final confirmed = await showConfirmDialog(
      title: 'Đăng xuất',
      message: 'Bạn có chắc muốn đăng xuất?',
      confirmLabel: 'Đăng xuất',
    );

    if (confirmed) {
      await TokenStorage.clearAll();
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
