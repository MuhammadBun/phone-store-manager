import 'package:get/get.dart';
import 'package:myapp/data/database/dao/accessory_dao.dart';
import 'package:myapp/data/models/accessory_model.dart';

class AccessoryController extends GetxController {
  final AccessoryDao _dao;
  AccessoryController(this._dao);

  final accessories = <Accessory>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadAccessories();
  }

  Future<void> loadAccessories() async {
    isLoading.value = true;
    final result = await _dao.getAllAccessories();
    accessories.assignAll(result);
    isLoading.value = false;
  }

  Future<void> addAccessory(Accessory accessory) async {
    final id = await _dao.insertAccessory(accessory);
    accessory.id = id;
    accessories.insert(0, accessory);
  }

  Future<void> updateAccessory(Accessory accessory) async {
    await _dao.updateAccessory(accessory);

    final index =
        accessories.indexWhere((a) => a.id == accessory.id);
    if (index != -1) {
      accessories[index] = accessory;
    }
  }

  Future<void> deleteAccessory(int id) async {
    await _dao.deleteAccessory(id);
    accessories.removeWhere((a) => a.id == id);
  }

  Future<void> search(String query) async {
    isLoading.value = true;
    final result = await _dao.searchAccessoriesByName(query);
    accessories.assignAll(result);
    isLoading.value = false;
  }

  Future<void> filter({
    String? type,
    double? minPrice,
    double? maxPrice,
  }) async {
    isLoading.value = true;
    final result = await _dao.filterAccessories(
      type: type,
      minPrice: minPrice,
      maxPrice: maxPrice,
    );
    accessories.assignAll(result);
    isLoading.value = false;
  }


   Future<void> loadAccessoriesByCategory(int categoryId) async {
    final list = await _dao.filterAccessories(); // إذا عندك فئة محددة ضع شرط هنا
    // لو عندك حقل category_id في الاكسسوارات استخدمه
    accessories.assignAll(list.where((a) => a.type == 'other')); 
  }
}
