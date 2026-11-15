import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'calc_controller.dart';

class DetailScreen extends StatelessWidget {
  DetailScreen({super.key});

  final PenjumlahanController controller = Get.find<PenjumlahanController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Penjumlahan'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() {
                final data = controller.dataPenjumlahan.value;
                if (data == null) {
                  return const Text(
                    'Belum ada data',
                    style: TextStyle(fontSize: 16),
                  );
                }
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Angka Pertama : ${data.angka1}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        'Angka Kedua : ${data.angka2}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const Divider(height: 24.0),
                      Text(
                        'Hasil Penjumlahan : ${data.hasil}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 20.0),
              ElevatedButton(
                onPressed: () => Get.back(),
                child: const Text('Kembali'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
