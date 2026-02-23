import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/presentation/controllers/phone_controller.dart';
import 'package:myapp/data/models/phone_model.dart';

class PhonesPage extends StatefulWidget {
  final int categoryId;

  const PhonesPage({super.key, required this.categoryId});

  @override
  State<PhonesPage> createState() => _PhonesPageState();
}

class _PhonesPageState extends State<PhonesPage> {
  late final PhoneController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<PhoneController>();
    controller.loadPhonesByCategory(widget.categoryId);
  }

  Future<void> _addDummyPhone() async {
    final phone = PhoneModel(
      name: 'هاتف جديد',
      model: 'Model X',
      serialNumber: 'SN12345',
      costPrice: 100,
      listPrice: 150,
      categoryId: widget.categoryId,
    );

    await controller.addPhone(phone);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الهواتف')),
      body: Obx(() {
        if (controller.phones.isEmpty) {
          return const Center(child: Text('لا توجد هواتف'));
        }

        return ListView.builder(
          itemCount: controller.phones.length,
          itemBuilder: (context, index) {
            final phone = controller.phones[index];
            return ListTile(
              title: Text(phone.name),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: _addDummyPhone,
        child: const Icon(Icons.add),
      ),
    );
  }
}
