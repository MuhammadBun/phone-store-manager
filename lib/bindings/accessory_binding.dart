import 'package:get/get.dart';
import 'package:myapp/data/database/app_database.dart';
import 'package:myapp/data/database/dao/accessory_dao.dart';
import 'package:myapp/presentation/controllers/accessory_controller.dart';

class AccessoryBinding extends Bindings {
  @override
  void dependencies() {
    final db = Get.find<AppDatabase>().db;

    Get.lazyPut<AccessoryDao>(() => AccessoryDao(db));
    Get.lazyPut<AccessoryController>(
      () => AccessoryController(Get.find<AccessoryDao>()),
    );
  }
}

