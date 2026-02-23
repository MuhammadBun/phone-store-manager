import 'package:get/get.dart';
import 'package:myapp/bindings/accessory_binding.dart';
import 'package:myapp/bindings/dashboard_binding.dart';
import 'package:myapp/bindings/phone_binding.dart';
import 'package:myapp/presentation/screens/accessory/accessory_screen.dart';
import 'package:myapp/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:myapp/presentation/screens/phone/phones_screen.dart';
import 'package:myapp/presentation/screens/splash_screen/splash_screen.dart';
import 'package:myapp/test.dart';
import 'app_routes.dart';

 
class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashPage()),

    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(), // 🔴 هذا لازم
    ),

    GetPage(
      name: AppRoutes.phonesByCategory,
      page: () {
        final args = Get.arguments as int;
        return PhonesPage(categoryId: args);
      },
      binding: PhoneBinding(),
    ),

    GetPage(
      name: AppRoutes.accessoriesByCategory,
      page: () {
        final args = Get.arguments as int;
        return AccessoryPage(categoryId: args);
      },
      binding: AccessoryBinding(),
    ),

      GetPage(
      name: AppRoutes.test,
      page: () => const PieChartSample3(),
     ),
  ];
}
