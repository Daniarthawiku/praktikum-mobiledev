import 'package:bahan_tepe/data/repository/product_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../model/product.dart';

class ProductController extends GetxController {
  final ProductRepository repository;
  ProductController(this.repository);

  final products = <Product>[].obs;
  final loadError = RxnString();


  Future<void> loadProducts({String? succesMessage}) async {
    loadError.value = null;

    try {
      final result = await repository.getAll();
      products.value = result.data;
      Get.closeAllSnackbars();
      Get.snackbar(
        'Berhasil',
        succesMessage ?? result.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      loadError.value = _showError(e);
    }
  }

  Future<Product?> loadDetail(int id) async {
    try {
      return await repository.detail(id);
    } catch (e) {
      _showError(e);
      return null;
    }
  }

  Future<void> createProduct(String name, int price) async {
    try {
      final message = await repository.insert(name, price);
      Get.until((route) => route.isFirst);
      await loadProducts(succesMessage: message);
    } catch (e) {
      _showError(e);
    }
  }

  Future<void> updateProduct(int id, String name, int price) async {
    try {
      final message = await repository.update(id, name, price);
      Get.until((route) => route.isFirst);
      await loadProducts(succesMessage: message);
    } catch (e) {
      _showError(e);
    }
  }

  Future<void> delete(int id) async {
    try {
      final message = await repository.update(id);
      await loadProducts(succesMessage: message);
    } catch (e) {
      _showError(e);
    }
  }

  String _showError(Object error) {
    final message = error.toString().replaceFirst('Exception: ', '');
    Get.closeAllSnackbars();
    Get.snackbar('Error', message, snackPosition: SnackPosition.BOTTOM);
    return message;
  }
}
