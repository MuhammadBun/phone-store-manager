import 'package:get/get.dart';
import 'package:myapp/data/database/dao/transaction_item_dao.dart';
import 'package:myapp/data/models/transaction_item_model.dart';

class TransactionItemController extends GetxController {
  final TransactionItemDao _dao;

  // قائمة observable للبنود
  var items = <TransactionItemModel>[].obs;

  TransactionItemController(this._dao);

  /// جلب كل البنود الخاصة بمعاملة معينة
  Future<void> loadTransactionItems(int transactionId) async {
    try {
      final result = await _dao.getTransactionItems(transactionId);
      items.assignAll(result);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل جلب البنود');
    }
  }

  /// إضافة بند جديد
  Future<void> addTransactionItem(TransactionItemModel item) async {
    try {
      final id = await _dao.insertTransactionItem(item);
      final newItem = TransactionItemModel(
        id: id,
        transactionId: item.transactionId,
        phoneId: item.phoneId,
        accessoryId: item.accessoryId,
        quantity: item.quantity,
        unitPrice: item.unitPrice,
        totalPrice: item.totalPrice,
      );
      items.add(newItem);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل إضافة البند');
    }
  }

  /// تحديث بند
  Future<void> updateTransactionItem(TransactionItemModel item) async {
    try {
      await _dao.updateTransactionItem(item);
      final index = items.indexWhere((i) => i.id == item.id);
      if (index != -1) {
        items[index] = item;
        items.refresh();
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تحديث البند');
    }
  }

  /// حذف بند
  Future<void> deleteTransactionItem(int id) async {
    try {
      await _dao.deleteTransactionItem(id);
      items.removeWhere((i) => i.id == id);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل حذف البند');
    }
  }

  /// حساب إجمالي البنود
  double get totalPrice => items.fold(0, (sum, item) => sum + item.totalPrice);
}
