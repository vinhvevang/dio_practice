import 'package:flutter/material.dart';
import 'package:flutter_app_simple/feature/product/presentation/controller/product_controller.dart';

import 'package:get/get.dart';


/// Màn Home - bản rút gọn CHỈ hiển thị danh sách sản phẩm (lưới 2 cột, kéo
/// xuống làm mới, cuộn tới cuối tự tải thêm) và nút đăng xuất. Đã bỏ tìm
/// kiếm, bộ lọc, danh mục, giỏ hàng, và nút thêm/sửa/xóa sản phẩm.
class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Sản phẩm')),
        backgroundColor: const Color(0xFFF24E1E),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: controller.logout,
            tooltip: 'Đăng xuất',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.products.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.products.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 120),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: 64,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Không tìm thấy sản phẩm',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refresh,
          child: CustomScrollView(
            // controller: controller.scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              Obx(
                ()=> SliverPadding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.62,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final product = controller.products[index];
                
                        return Card(
                          margin: EdgeInsets.zero,
                          elevation: 1,
                          clipBehavior: Clip.antiAlias,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AspectRatio(
                                aspectRatio: 1,
                                child: product.image.isNotEmpty
                                    ? Image.network(
                                        product.image,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (_, __, ___) => _placeholder(),
                                      )
                                    : _placeholder(),
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      product.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                        height: 1.2,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    // if (product.category != null) ...[
                                    //   const SizedBox(height: 4),
                                    //   Container(
                                    //     padding: const EdgeInsets.symmetric(
                                    //       horizontal: 6,
                                    //       vertical: 2,
                                    //     ),
                                    //     decoration: BoxDecoration(
                                    //       color: Colors.blue.shade50,
                                    //       borderRadius:
                                    //           BorderRadius.circular(4),
                                    //     ),
                                    //     child: Text(
                                    //       product.category!.name,
                                    //       maxLines: 1,
                                    //       overflow: TextOverflow.ellipsis,
                                    //       style: TextStyle(
                                    //         fontSize: 10,
                                    //         color: Colors.blue.shade700,
                                    //       ),
                                    //     ),
                                    //   ),
                                    // ],
                                    const SizedBox(height: 4),
                                    Text(
                                      'Mã: ${product.code}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                    "${ product.price}",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Color(0xFFF24E1E),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Kho: ${product.stock}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: product.stock <= 5
                                            ? Colors.red
                                            : Colors.grey,
                                        fontWeight: product.stock <= 5
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      childCount: controller.products.length,
                    ),
                  ),
                ),
              ),
              // Spinner load-thêm: sliver riêng, full-width màn hình.
              if (controller.isLoadingMore.value)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
            ],
          ),
        );
      }),
      floatingActionButton: _AddProductFab(),
    );
  }

  Widget _placeholder() => Container(
        color: Colors.grey.shade200,
        child: const Icon(Icons.image, color: Colors.grey),
      );
}
class _AddProductFab extends GetView<HomeController> {
  const _AddProductFab();

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: controller.goToAddProduct,
      icon: const Icon(Icons.add),
      label: const Text('Thêm SP'),
      backgroundColor:Colors.amber,
      foregroundColor: Colors.white,
    );
  }
}