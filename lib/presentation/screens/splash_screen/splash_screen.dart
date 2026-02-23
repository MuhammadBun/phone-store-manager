import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/core/routes/app_routes.dart';
 
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});  

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Get.offAllNamed(AppRoutes.test);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
