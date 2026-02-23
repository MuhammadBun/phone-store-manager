import 'package:get/get.dart';
import 'package:myapp/data/database/app_database.dart';
import 'package:myapp/data/database/dao/category_dao.dart';
import 'package:myapp/presentation/controllers/category_controller.dart';

class CategoryBinding extends Bindings {
  @override
  void dependencies() {
    final db = Get.find<AppDatabase>().db;

    Get.lazyPut<CategoryDao>(() => CategoryDao(db));
    Get.lazyPut<CategoryController>(
      () => CategoryController(Get.find<CategoryDao>()),
    );
  }
}

