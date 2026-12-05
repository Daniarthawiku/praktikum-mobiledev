import 'package:get/get.dart';

import 'service/service_http_client.dart';
import 'data/repository/product_repository.dart';
import 'presentation/controller/product_controller.dart';

class AppBinding extends Bindings {
  static void dispose() {
    if (Get.isRegistered<ServiceHttpClient>()) {
      Get.find<ServiceHttpClient>().close();
      Get.delete<ServiceHttpClient>(force: true);
    }
  }

  @override
  void dependencies() {
    Get.put(ServiceHttpClient(), permanent: true);
    Get.put<ProductRepository>(
      ProductRepositoryImpl(Get.find<ServiceHttpClient>()),
    );
    Get.put(ProductController(Get.find<ProductRepository>()));
  }
}
