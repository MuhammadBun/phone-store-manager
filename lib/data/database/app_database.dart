import 'package:myapp/data/database/tables/accessory_table.dart';
import 'package:myapp/data/database/tables/category_table.dart';
import 'package:myapp/data/database/tables/contact_table.dart';
import 'package:myapp/data/database/tables/phone_table.dart';
import 'package:myapp/data/database/tables/transaction_table.dart';
import 'package:myapp/data/database/tables/transaction_items_table.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static const _dbName = 'shop.db';
  static const _dbVersion = 1;

  static final AppDatabase instance = AppDatabase._internal();
  AppDatabase._internal();

  late final Database _db;

  /// 🔹 تهيئة قاعدة البيانات (تُستدعى مرة واحدة)
  Future<void> init() async {
    final path = join(await getDatabasesPath(), _dbName);

    _db = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
    );
  }

  /// 🔹 Database جاهزة (بدون Future)
  Database get db => _db;

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(CategoriesTable.create);
    await db.execute(ContactsTable.create);
    await db.execute(PhonesTable.create);
    await db.execute(AccessoriesTable.create);
    await db.execute(TransactionsTable.create);
    await db.execute(TransactionItemsTable.create);
  }
}
