import 'package:get/get.dart';
import 'package:myapp/data/database/app_database.dart';
import 'package:myapp/data/database/dao/transaction_dao.dart';
import 'package:myapp/presentation/controllers/transaction_controller.dart';

class TransactionBinding extends Bindings {
  @override
  void dependencies() {
    final db = Get.find<AppDatabase>().db;

    Get.lazyPut<TransactionDao>(() => TransactionDao(db));
    Get.lazyPut<TransactionController>(
      () => TransactionController(Get.find<TransactionDao>()),
    );
  }
}

