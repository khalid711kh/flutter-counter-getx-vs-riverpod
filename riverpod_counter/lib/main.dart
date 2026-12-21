// العداد التفاعلي - نسخة Riverpod 2.x
// إعداد الطالب: خالد نصر الطهيف
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: RiverpodCounterApp()));
}

class RiverpodCounterApp extends StatelessWidget {
  const RiverpodCounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'العداد - Riverpod',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      builder: (context, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      initialRoute: AppRoutes.home,
      routes: AppRoutes.table,
    );
  }
}
