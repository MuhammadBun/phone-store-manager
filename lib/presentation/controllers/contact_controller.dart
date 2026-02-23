import 'package:get/get.dart';
import 'package:myapp/data/database/dao/contact_dao.dart';
import 'package:myapp/data/models/contact_model.dart';

class ContactController extends GetxController {
  final ContactDao _dao;

  ContactController(this._dao);

  // الحالة
  final RxList<Contact> contacts = <Contact>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadContacts();
  }

  // ========================
  // CRUD
  // ========================

  Future<void> loadContacts() async {
    try {
      isLoading.value = true;
      final result = await _dao.getAllContacts();
      contacts.assignAll(result);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addContact(Contact contact) async {
    try {
      final id = await _dao.insertContact(contact);
      contact.id = id;
      contacts.add(contact);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل إضافة العميل');
    }
  }

  Future<void> updateContact(Contact contact) async {
    try {
      await _dao.updateContact(contact);

      final index = contacts.indexWhere((c) => c.id == contact.id);
      if (index != -1) {
        contacts[index] = contact;
        contacts.refresh();
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تحديث العميل');
    }
  }

  Future<void> deleteContact(int id) async {
    try {
      await _dao.deleteContact(id);
      contacts.removeWhere((c) => c.id == id);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل حذف العميل');
    }
  }

  // ========================
  // Search
  // ========================

  Future<void> searchByName(String name) async {
    try {
      if (name.isEmpty) {
        await loadContacts();
        return;
      }

      final result = await _dao.searchContactsByName(name);
      contacts.assignAll(result);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل البحث');
    }
  }
}
