import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/presentation/controllers/category_controller.dart';
import 'package:myapp/data/models/category_model.dart';

class CategoryDialog {
  static Future<void> show() async {
    final controller = Get.find<CategoryController>();

    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController();
    final iconCtrl = TextEditingController();

    final RxString categoryType = 'phone'.obs; // phone / accessory

    await showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ===== Header =====
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'إضافة فئة جديدة',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: const Icon(Icons.close, color: Colors.red),
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ===== Name =====
                  _field(
                    controller: nameCtrl,
                    hint: 'اسم الفئة',
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'اسم الفئة مطلوب' : null,
                  ),

                  const SizedBox(height: 14),

                  // ===== Icon =====
                  _field(
                    controller: iconCtrl,
                    hint: 'رمز الفئة (📱)',
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'الرمز مطلوب';
                      }
                      if (v.length > 2) {
                        return 'رمز واحد أو اثنين فقط';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 14),

                  // ===== Category Type =====
                  Obx(() {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: categoryType.value,
                          isExpanded: true,
                          items: const [
                            DropdownMenuItem(
                              value: 'phone',
                              child: Text('فئة هواتف'),
                            ),
                            DropdownMenuItem(
                              value: 'accessory',
                              child: Text('فئة إكسسوارات'),
                            ),
                          ],
                          onChanged: (v) => categoryType.value = v!,
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 24),

                  // ===== Submit =====
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () async {
                        if (!formKey.currentState!.validate()) return;

                        try {
                          await controller.addCategory(
                            Category(
                              name: nameCtrl.text.trim(),
                              icon: iconCtrl.text.trim(),
                              type: categoryType.value,
                            ),
                          );

                          Get.back();
                          Get.snackbar('تم', 'تمت إضافة الفئة بنجاح',
                              snackPosition: SnackPosition.BOTTOM);
                        } catch (_) {
                          Get.snackbar(
                            'خطأ',
                            'فشل إضافة الفئة',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                        }
                      },
                      child: const Text(
                        'إضافة',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ===== Reusable Field =====
  static Widget _field({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.withOpacity(0.3)),
        border: InputBorder.none,
        filled: true,
        fillColor: Colors.grey.withOpacity(0.05),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
    );
  }
}
