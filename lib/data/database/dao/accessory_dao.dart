import 'package:myapp/data/models/accessory_model.dart';
import 'package:sqflite/sqflite.dart';

class AccessoryDao {
  final Database db;
  AccessoryDao(this.db);

  // إنشاء اكسسوار
  Future<int> insertAccessory(Accessory accessory) async {
    return await db.insert('accessories', accessory.toMap());
  }

  // جلب كل الاكسسوارات
  Future<List<Accessory>> getAllAccessories() async {
    final result = await db.query('accessories', orderBy: 'created_at DESC');
    return result.map((e) => Accessory.fromMap(e)).toList();
  }

  // تحديث
  Future<int> updateAccessory(Accessory accessory) async {
    return await db.update('accessories', accessory.toMap(),
        where: 'id = ?', whereArgs: [accessory.id]);
  }

  // حذف
  Future<int> deleteAccessory(int id) async {
    return await db.delete('accessories', where: 'id = ?', whereArgs: [id]);
  }

  // البحث بالاسم
  Future<List<Accessory>> searchAccessoriesByName(String name) async {
    final result = await db.query(
      'accessories',
      where: 'name LIKE ?',
      whereArgs: ['%$name%'],
    );
    return result.map((e) => Accessory.fromMap(e)).toList();
  }

  // فلترة حسب النوع والسعر
  Future<List<Accessory>> filterAccessories({
    String? type,
    double? minPrice,
    double? maxPrice,
  }) async {
    String where = '';
    List<dynamic> args = [];

    if (type != null) {
      where += (where.isEmpty ? '' : ' AND ') + 'type = ?';
      args.add(type);
    }
    if (minPrice != null) {
      where += (where.isEmpty ? '' : ' AND ') + 'list_price >= ?';
      args.add(minPrice);
    }
    if (maxPrice != null) {
      where += (where.isEmpty ? '' : ' AND ') + 'list_price <= ?';
      args.add(maxPrice);
    }

    final result = await db.query('accessories', where: where.isEmpty ? null : where, whereArgs: args);
    return result.map((e) => Accessory.fromMap(e)).toList();
  }
}
