// العداد التفاعلي - نسخة GetX
// إعداد الطالب: خالد نصر الطهيف
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const GetXCounterApp());
}

class GetXCounterApp extends StatelessWidget {
  const GetXCounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'العداد - GetX',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      builder: (context, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      initialBinding: AppBinding(),
      initialRoute: AppRoutes.home,
      getPages: appPages,
    );
  }
}
