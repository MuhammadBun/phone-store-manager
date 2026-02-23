import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/presentation/controllers/accessory_controller.dart';
import 'package:myapp/data/models/accessory_model.dart';

class AccessoryPage extends StatefulWidget {
  final int categoryId; // الفئة التي نعرض لها الاكسسوارات
  const AccessoryPage({super.key, required this.categoryId});

  @override
  State<AccessoryPage> createState() => _AccessoryPageState();
}

class _AccessoryPageState extends State<AccessoryPage> {
  late AccessoryController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<AccessoryController>();
    controller.loadAccessoriesByCategory(widget.categoryId);
  }

  // إضافة أكسسوار dummy برمجياً
  Future<void> _addDummyAccessory() async {
    final accessory = Accessory(
      name: 'اكسسوار جديد',
      type: 'other',
      quantity: 1,
      costPrice: 50.0,
      listPrice: 80.0,
      status: 'in_stock',
    );
    await controller.addAccessory(accessory);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأكسسوارات')),
      body: Obx(() {
        if (controller.accessories.isEmpty) {
          return const Center(child: Text('لا يوجد أكسسوارات'));
        }
        return ListView.builder(
          itemCount: controller.accessories.length,
          itemBuilder: (context, index) {
            final accessory = controller.accessories[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                title: Text(accessory.name),
                subtitle: Text('النوع: ${accessory.type} - الكمية: ${accessory.quantity}'),
                trailing: Text('${accessory.listPrice?.toStringAsFixed(2) ?? 0} ر.س'),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: _addDummyAccessory,
        child: const Icon(Icons.add),
      ),
    );
  }
}
