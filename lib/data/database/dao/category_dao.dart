import 'package:myapp/data/models/category_model.dart';
import 'package:sqflite/sqflite.dart';

class CategoryDao {
  final Database db;
  CategoryDao(this.db);

  // إنشاء فئة جديدة
  Future<int> insertCategory(Category category) async {
    return await db.insert('categories', category.toMap());
  }

  // جلب كل الفئات
  Future<List<Category>> getAllCategories() async {
    final result = await db.query('categories');
    return result.map((e) => Category.fromMap(e)).toList();
  }

  // تحديث فئة
  Future<int> updateCategory(Category category) async {
    return await db.update(
      'categories',
      category.toMap(),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }

  // حذف فئة
  Future<int> deleteCategory(int id) async {
    return await db.delete(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteCategoryByName(String name) async {
  return await db.delete(
    'categories',
    where: 'name = ?',
    whereArgs: [name],
  );
}

}
