import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Penjumlahan {
  final int angka1;
  final int angka2;
  final int hasil;

  Penjumlahan({
    required this.angka1,
    required this.angka2, 
    required this.hasil,
  });
}

class PenjumlahanController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final angka1Controller = TextEditingController();
  final angka2Controller = TextEditingController();

  final dataPenjumlahan = Rxn<Penjumlahan>();
  final jumlahPerhitungan = 0.obs;

  void hitungPenjumlahan() {
    if (formKey.currentState!.validate()) {
      final angka1 = int.parse(angka1Controller.text.trim());
      final angka2 = int.parse(angka2Controller.text.trim());
      final hasil = angka1 + angka2;

      dataPenjumlahan.value = Penjumlahan(
        angka1: angka1,
        angka2: angka2,
        hasil: hasil,
      );
      jumlahPerhitungan.value++;

      Get.snackbar(
        'Berhasil',
        'Proses penjumlahan berhasil dilakukan ($angka1 + $angka2 = $hasil)',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  @override
  void onClose() {
    angka1Controller.dispose();
    angka2Controller.dispose();
    super.onClose();
  }
}

