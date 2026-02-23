import 'package:get/get.dart';
import 'package:myapp/data/database/app_database.dart';
import 'package:myapp/data/database/dao/contact_dao.dart';
import 'package:myapp/presentation/controllers/contact_controller.dart';

class ContactBinding extends Bindings {
  @override
  void dependencies() {
    final db = Get.find<AppDatabase>().db;

    Get.lazyPut<ContactDao>(() => ContactDao(db));
    Get.lazyPut<ContactController>(
      () => ContactController(Get.find<ContactDao>()),
    );
  }
}
