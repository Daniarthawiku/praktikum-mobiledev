import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/format_rupiah.dart';
import '../../controller/product_controller.dart';
import 'tambah_product_page.dart';
import 'detail_product_page.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Produk'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            onPressed: controller.loadProducts,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.to(() => const TambahProductPage()),
        icon: const Icon(Icons.add),
        label: const Text('Tambah produk'),
      ),
      body: Obx(() {
        final products = controller.products;
        final error = controller.loadError.value;
        return Column(
          children: [
            if (error != null)
              ListTile(
                title: Text(error),
                trailing: TextButton(
                  onPressed: controller.loadProducts,
                  child: const Text('Coba lagi'),
                ),
              ),
            if (products.isEmpty && error == null)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Text('Belum ada produk.'),
              ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.loadProducts,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ListTile(
                      key: ValueKey(product.id),
                      title: Text(product.nama),
                      subtitle: Text(
                        '#${product.id} · ${formatRupiah(product.price)}',
                      ),
                      onTap: () async {
                        final detail = await controller.loadDetail(product.id);
                        if (detail == null || !context.mounted) return;
                        Get.to(() => DetailProductPage(product: detail));
                      },
                      trailing: IconButton(
                        tooltip: 'Hapus ${product.nama}',
                        onPressed: () async {
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Hapus produk?'),
                              content: Text(
                                '"${product.name}" akan dihapus dari katalog.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Batal'),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text('Hapus'),
                                ),
                              ],
                            ),
                          );
                          if (confirmed != true || !context.mounted) return;
                          await controller.delete(product.id);
                        },
                        icon: const Icon(Icons.delete_outline),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
