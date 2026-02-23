import 'package:get/get.dart';
import 'package:myapp/data/database/dao/category_dao.dart';
import 'package:myapp/data/models/category_model.dart';

class CategoryController extends GetxController {
  final CategoryDao _dao;

  CategoryController(this._dao);

  /// الحالة
  final categories = <Category>[].obs;
  final isLoading = false.obs;

  /// يُستدعى تلقائيًا عند إنشاء الكنترولر
  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  /// جلب كل الفئات
  Future<void> loadCategories() async {
    try {
      isLoading.value = true;
      final result = await _dao.getAllCategories();
      categories.assignAll(result);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تحميل الفئات');
    } finally {
      isLoading.value = false;
    }
  }

  /// إضافة فئة
  Future<void> addCategory(Category category) async {
    try {
      final id = await _dao.insertCategory(category);

      // تعديل نفس الكائن
      category.id = id;

      // تحديث الحالة مباشرة
      categories.add(category);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل إضافة الفئة');
    }
  }

  /// تعديل فئة
  Future<void> updateCategory(Category category) async {
    try {
      await _dao.updateCategory(category);

      final index = categories.indexWhere((c) => c.id == category.id);

      if (index != -1) {
        categories[index] = category;
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تعديل الفئة');
    }
  }

  /// حذف فئة بالـ id
  Future<void> deleteCategory(int id) async {
    try {
      await _dao.deleteCategory(id);
      categories.removeWhere((c) => c.id == id);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل حذف الفئة');
    }
  }

  /// حذف فئة بالاسم (اختياري)
  Future<void> deleteCategoryByName(String name) async {
    try {
      await _dao.deleteCategoryByName(name);
      categories.removeWhere((c) => c.name == name);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل حذف الفئة');
    }
  }

  Future<void> insertTestCategories() async {
    final testCategories = [
      Category(name: 'هواتف', icon: '📱'),
      Category(name: 'إكسسوارات', icon: '🎧'),
      Category(name: 'صيانة', icon: '🛠️'),
    ];

    for (final cat in testCategories) {
      await addCategory(cat);
    }
  }
}
