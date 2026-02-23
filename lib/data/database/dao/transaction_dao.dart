import 'package:myapp/data/models/transaction_item_model.dart';
import 'package:myapp/data/models/transaction_model.dart';
import 'package:sqflite/sqflite.dart';
 

class TransactionDao {
  final Database db;
  TransactionDao(this.db);

  Future<int> insertTransaction(TransactionModel transaction) async {
    return await db.insert('transactions', transaction.toMap());
  }

  Future<List<TransactionModel>> getAllTransactions() async {
    final result = await db.query('transactions', orderBy: 'transaction_date DESC');
    return result.map((e) => TransactionModel.fromMap(e)).toList();
  }

  Future<int> updateTransaction(TransactionModel transaction) async {
    return await db.update('transactions', transaction.toMap(),
        where: 'id = ?', whereArgs: [transaction.id]);
  }

  Future<int> deleteTransaction(int id) async {
    return await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }

  // جلب البنود حسب المعاملة
  Future<List<TransactionItemModel>> getTransactionItems(int transactionId) async {
    final result = await db.query(
      'transaction_items',
      where: 'transaction_id = ?',
      whereArgs: [transactionId],
    );
    return result.map((e) => TransactionItemModel.fromMap(e)).toList();
  }
}
