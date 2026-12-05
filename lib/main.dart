import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_binding.dart';
import 'presentation/pages/product/product_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Katalog Produk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xff16664d)),
      darkTheme: ThemeData(
        colorSchemeSeed: const Color(0xff16664d),
        brightness: Brightness.dark,
      ),
      initialBinding: AppBinding(),
      onDispose: AppBinding.dispose,
      home: const ProductPage(),
    );
  }
}
