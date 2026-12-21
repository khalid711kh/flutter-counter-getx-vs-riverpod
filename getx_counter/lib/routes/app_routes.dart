import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../controllers/lifecycle_logger.dart';
import '../views/counter_page.dart';
import '../views/home_page.dart';

abstract class AppRoutes {
  static const String home = '/';
  static const String counter = '/counter';
}

/// يُنفَّذ مرة واحدة عند بدء التطبيق: الخدمة دائمة (permanent).
class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<LifecycleLogger>(LifecycleLogger(), permanent: true);
  }
}

/// يُنفَّذ عند فتح شاشة العداد؛ يُحذف المتحكم تلقائياً عند مغادرتها (onClose).
class CounterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CounterController>(() => CounterController());
  }
}

final List<GetPage<dynamic>> appPages = [
  GetPage(name: AppRoutes.home, page: () => const HomePage()),
  GetPage(
    name: AppRoutes.counter,
    page: () => const CounterPage(),
    binding: CounterBinding(),
    transition: Transition.fadeIn,
  ),
];
