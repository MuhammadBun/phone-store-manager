import 'package:myapp/data/database/tables/phone_table.dart';
import 'package:myapp/data/models/phone_model.dart';
import 'package:sqflite/sqflite.dart';

class PhoneDao {
  final Database db;
  PhoneDao(this.db);

  // إنشاء هاتف جديد
  Future<int> insertPhone(PhoneModel phone) async {
    return await db.insert(PhonesTable.tableName, phone.toMap());
  }

  // جلب كل الهواتف
  Future<List<PhoneModel>> getAllPhones() async {
    final result = await db.query(
      PhonesTable.tableName,
      orderBy: 'acquired_date DESC', // بدل created_at
    );
    return result.map((e) => PhoneModel.fromMap(e)).toList();
  }

  // تحديث هاتف
  Future<int> updatePhone(PhoneModel phone) async {
    return await db.update(
      PhonesTable.tableName,
      phone.toMap(),
      where: 'id = ?',
      whereArgs: [phone.id],
    );
  }

  // حذف هاتف
  Future<int> deletePhone(int id) async {
    return await db.delete(
      PhonesTable.tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // البحث بالاسم
  Future<List<PhoneModel>> searchPhonesByName(String name) async {
    final result = await db.query(
      PhonesTable.tableName,
      where: 'name LIKE ?',
      whereArgs: ['%$name%'],
    );
    return result.map((e) => PhoneModel.fromMap(e)).toList();
  }

  // فلترة حسب الفئة والمواصفات والسعر
  Future<List<PhoneModel>> filterPhones({
    int? categoryId,
    String? ram,
    String? storage,
    double? minPrice,
    double? maxPrice,
  }) async {
    String where = '';
    List<dynamic> args = [];

    if (categoryId != null) {
      where += (where.isEmpty ? '' : ' AND ') + 'category_id = ?';
      args.add(categoryId);
    }
    if (ram != null) {
      where += (where.isEmpty ? '' : ' AND ') + 'ram = ?';
      args.add(ram);
    }
    if (storage != null) {
      where += (where.isEmpty ? '' : ' AND ') + 'storage = ?';
      args.add(storage);
    }
    if (minPrice != null) {
      where += (where.isEmpty ? '' : ' AND ') + 'list_price >= ?';
      args.add(minPrice);
    }
    if (maxPrice != null) {
      where += (where.isEmpty ? '' : ' AND ') + 'list_price <= ?';
      args.add(maxPrice);
    }

    final result = await db.query(
      PhonesTable.tableName,
      where: where.isEmpty ? null : where,
      whereArgs: args,
    );
    return result.map((e) => PhoneModel.fromMap(e)).toList();
  }

  // جلب الهواتف حسب الفئة
  Future<List<PhoneModel>> getPhonesByCategory(int categoryId) async {
    final result = await db.query(
      PhonesTable.tableName,
      where: 'category_id = ?',
      whereArgs: [categoryId],
      orderBy: 'acquired_date DESC',
    );
    return result.map((e) => PhoneModel.fromMap(e)).toList();
  }
}
