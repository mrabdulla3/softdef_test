import 'package:get/get.dart';
import '../controllers/shelf_life_controller.dart';

class ShelfLifeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShelfLifeController>(() => ShelfLifeController());
  }
}
