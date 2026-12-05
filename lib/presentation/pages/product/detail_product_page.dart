import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../model/product.dart';
import '../../../utils/format_rupiah.dart';
import 'edit_product_page.dart';

class DetailProductPage extends StatelessWidget {
  const DetailProductPage({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(product.nama, style: Theme.of(context).textTheme.headlineSmall),
          Text('Produk #${product.id}'),
          Text(formatRupiah(product.price)),
          FilledButton(
            onPressed: () => Get.to(() => EditProductPage(product: product)), 
            child: const Text('Ubah')
          ),
        ],
      ),
    );
  }
}
