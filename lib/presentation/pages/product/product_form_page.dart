import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../model/product.dart';
import '../../controller/product_controller.dart';

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key, this.product});

  final Product? product;

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _controller = Get.find<ProductController>();
  late final _name = TextEditingController(text: widget.product?.nama);
  late final _price = TextEditingController(
    text: widget.product?.price.toString(),
  );

  Future<void>? _submission;

  void _submitOnce() {
    _submission ??= _save().whenComplete(() => _submission = null);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final id = widget.product?.id;
    final name = _name.text.trim();
    final price = int.parse(_price.text);
    if (id == null) {
      await _controller.createProduct(name, price);
    } else {
      await _controller.updateProduct(id, name, price);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? 'Tambah produk' : 'Ubah produk'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nama produk'),
              validator: (value) {
                final length = (value ?? '').trim().runes.length;
                return length < 4 || length > 255
                    ? 'Nama harus berisi 4–255 karakter.'
                    : null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _price,
              decoration: const InputDecoration(
                labelText: 'Harga',
                prefixText: 'Rp ',
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (value) {
                final price = int.tryParse(value ?? '');
                return price == null || price < 1000000 || price > 2147483647
                    ? 'Masukkan harga 1.000.000–2.147.483.647.'
                    : null;
              },
            ),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: _submitOnce,
              child: const Text('Simpan produk'),
            ),
          ],
        ),
      ),
    );
  }
}
