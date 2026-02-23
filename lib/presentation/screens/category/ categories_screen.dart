// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:myapp/presentation/controllers/category_controller.dart';
// import 'package:myapp/presentation/widgets/category/category_dialog.dart';
// import 'package:myapp/core/routes/app_routes.dart';

// class CategoryPage extends GetView<CategoryController> {
//   const CategoryPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('الفئات'),
//       ),
//       body: Obx(() {
//         if (controller.categories.isEmpty) {
//           return const Center(child: Text('لا توجد فئات'));
//         }

//         return ListView.builder(
//           itemCount: controller.categories.length,
//           itemBuilder: (context, index) {
//             final category = controller.categories[index];
//             return ListTile(
//               leading: Text(category.icon, style: const TextStyle(fontSize: 22)),
//               title: Text(category.name),
//               trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//               onTap: () {
//                 // عند الضغط على أي فئة، الانتقال لصفحة الهواتف مع تمرير categoryId
//                 Get.toNamed(
//                   AppRoutes.phonesByCategory,
//                   arguments: category.id,
//                 );
//               },
//             );
//           },
//         );
//       }),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           // فتح الديالوغ لإضافة فئة جديدة
//           await CategoryDialog.show();
//         },
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/presentation/controllers/category_controller.dart';
import 'package:myapp/core/routes/app_routes.dart';

class CategoryListSection extends StatelessWidget {
  const CategoryListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final CategoryController controller = Get.find();

    return Obx(() {
      if (controller.categories.isEmpty) {
        return const Center(child: Text('لا توجد فئات'));
      }

      return ListView.separated(
        itemCount: controller.categories.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final category = controller.categories[index];

          return ListTile(
            leading: Text(category.icon, style: const TextStyle(fontSize: 22)),
            title: Text(category.name),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              if (category.type == 'phone') {
                Get.toNamed(
                  AppRoutes.phonesByCategory,
                  arguments: category.id,
                );
              } else if (category.type == 'accessory') {
                Get.toNamed(
                  AppRoutes.accessoriesByCategory,
                  arguments: category.id,
                );
              } else {
                Get.snackbar(
                  'خطأ',
                  'نوع الفئة غير معروف',
                  snackPosition: SnackPosition.BOTTOM,
                );
              }
            },
          );
        },
      );
    });
  }
}
