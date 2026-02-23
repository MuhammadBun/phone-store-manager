import 'package:flutter/material.dart';

import 'package:myapp/presentation/widgets/dashboard/search_widget.dart';
import 'package:myapp/presentation/widgets/dashboard/stat_section.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'اللوحة الرئيسية',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: Column(children: [AppSearchBar(), Text('اخر العمليات') , SalesStatCard(
  salesData: [100, 120, 80, 140, 60, 90, 130], // بيانات الأيام السبعة الماضية
)
]),
    );
  }
}
