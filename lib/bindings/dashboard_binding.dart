import 'package:get/get.dart';
import 'package:myapp/data/database/app_database.dart';
import 'package:myapp/data/database/dao/category_dao.dart';
import 'package:myapp/data/database/dao/phone_dao.dart';
//import 'package:myapp/presentation/controllers/dashboard_controller.dart';
import 'package:myapp/presentation/controllers/category_controller.dart';
import 'package:myapp/presentation/controllers/phone_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    final db = Get.find<AppDatabase>().db;

    Get.lazyPut<CategoryDao>(() => CategoryDao(db));
    Get.lazyPut<PhoneDao>(() => PhoneDao(db));

    Get.lazyPut<CategoryController>(
      () => CategoryController(Get.find<CategoryDao>()),
    );
    Get.lazyPut<PhoneController>(
      () => PhoneController(Get.find<PhoneDao>()),
    );
  }
}

