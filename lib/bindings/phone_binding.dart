import 'package:get/get.dart';
import 'package:myapp/data/database/app_database.dart';
import 'package:myapp/data/database/dao/phone_dao.dart';
import 'package:myapp/presentation/controllers/phone_controller.dart';

class PhoneBinding extends Bindings {
  @override
  void dependencies() {
    final db = Get.find<AppDatabase>().db;

    Get.lazyPut<PhoneDao>(() => PhoneDao(db));
    Get.lazyPut<PhoneController>(
      () => PhoneController(Get.find<PhoneDao>()),
    );
  }
}
