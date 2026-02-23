import 'package:get/get.dart';
import 'package:myapp/data/database/dao/phone_dao.dart';
import 'package:myapp/data/models/phone_model.dart';

class PhoneController extends GetxController {
  final PhoneDao _dao;
  PhoneController(this._dao);

  final phones = <PhoneModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadPhones();
  }

  /// جلب كل الهواتف
  Future<void> loadPhones() async {
    try {
      isLoading.value = true;
      final result = await _dao.getAllPhones();
      phones.assignAll(result);
    } finally {
      isLoading.value = false;
    }
  }

  /// إضافة هاتف
  Future<void> addPhone(PhoneModel phone) async {
    final id = await _dao.insertPhone(phone);
    phone.id = id; // بما أن الموديل mutable
    phones.insert(0, phone);
  }

  /// تحديث هاتف
  Future<void> updatePhone(PhoneModel phone) async {
    await _dao.updatePhone(phone);

    final index = phones.indexWhere((p) => p.id == phone.id);
    if (index != -1) {
      phones[index] = phone;
    }
  }

  /// حذف هاتف
  Future<void> deletePhone(int id) async {
    await _dao.deletePhone(id);
    phones.removeWhere((p) => p.id == id);
  }

  /// بحث
  Future<void> search(String query) async {
    isLoading.value = true;
    final result = await _dao.searchPhonesByName(query);
    phones.assignAll(result);
    isLoading.value = false;
  }

  /// فلترة
  Future<void> filter({
    int? categoryId,
    String? ram,
    String? storage,
    double? minPrice,
    double? maxPrice,
  }) async {
    isLoading.value = true;
    final result = await _dao.filterPhones(
      categoryId: categoryId,
      ram: ram,
      storage: storage,
      minPrice: minPrice,
      maxPrice: maxPrice,
    );
    phones.assignAll(result);
    isLoading.value = false;
  }

  Future<void> loadPhonesByCategory(int categoryId) async {
  try {
    isLoading.value = true;
    final result = await _dao.getPhonesByCategory(categoryId);
    phones.assignAll(result);
  } finally {
    isLoading.value = false;
  }
}

}
