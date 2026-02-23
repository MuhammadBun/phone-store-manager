import 'package:get/get.dart';
import 'package:myapp/data/database/dao/transaction_dao.dart';
import 'package:myapp/data/models/transaction_model.dart';
import 'package:myapp/data/models/transaction_item_model.dart';

class TransactionController extends GetxController {
  final TransactionDao _dao;
  TransactionController(this._dao);

  final transactions = <TransactionModel>[].obs;
  final items = <TransactionItemModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    isLoading.value = true;
    final result = await _dao.getAllTransactions();
    transactions.assignAll(result);
    isLoading.value = false;
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    final id = await _dao.insertTransaction(transaction);
    transaction.id = id;
    transactions.insert(0, transaction);
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    await _dao.updateTransaction(transaction);

    final index =
        transactions.indexWhere((t) => t.id == transaction.id);
    if (index != -1) {
      transactions[index] = transaction;
    }
  }

  Future<void> deleteTransaction(int id) async {
    await _dao.deleteTransaction(id);
    transactions.removeWhere((t) => t.id == id);
  }

  /// تحميل بنود معاملة
  Future<void> loadItems(int transactionId) async {
    isLoading.value = true;
    final result = await _dao.getTransactionItems(transactionId);
    items.assignAll(result);
    isLoading.value = false;
  }
}
