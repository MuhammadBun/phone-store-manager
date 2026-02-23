import 'package:myapp/data/models/transaction_item_model.dart';
import 'package:sqflite/sqflite.dart';

class TransactionItemDao {
  final Database db;
  TransactionItemDao(this.db);

  /// إضافة بند جديد
  Future<int> insertTransactionItem(TransactionItemModel item) async {
    return await db.insert('transaction_items', item.toMap());
  }

  /// جلب كل البنود
  Future<List<TransactionItemModel>> getAllTransactionItems() async {
    final result = await db.query('transaction_items', orderBy: 'id ASC');
    return result.map((e) => TransactionItemModel.fromMap(e)).toList();
  }

  /// جلب البنود حسب المعاملة
  Future<List<TransactionItemModel>> getTransactionItems(int transactionId) async {
    final result = await db.query(
      'transaction_items',
      where: 'transaction_id = ?',
      whereArgs: [transactionId],
    );
    return result.map((e) => TransactionItemModel.fromMap(e)).toList();
  }

  /// تحديث بند
  Future<int> updateTransactionItem(TransactionItemModel item) async {
    return await db.update(
      'transaction_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  /// حذف بند
  Future<int> deleteTransactionItem(int id) async {
    return await db.delete(
      'transaction_items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// حذف جميع البنود المرتبطة بمعاملة
  Future<int> deleteTransactionItemsByTransaction(int transactionId) async {
    return await db.delete(
      'transaction_items',
      where: 'transaction_id = ?',
      whereArgs: [transactionId],
    );
  }

  /// جلب مجموع السعر الإجمالي لبنود معاملة
  Future<double> getTotalPriceForTransaction(int transactionId) async {
    final result = await db.rawQuery(
      'SELECT SUM(total_price) as total FROM transaction_items WHERE transaction_id = ?',
      [transactionId],
    );

    if (result.isNotEmpty && result.first['total'] != null) {
      return (result.first['total'] as num).toDouble();
    }
    return 0.0;
  }
}
