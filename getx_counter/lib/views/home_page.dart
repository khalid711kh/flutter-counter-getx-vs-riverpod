import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/lifecycle_logger.dart';
import '../routes/app_routes.dart';
import '../widgets/buttons.dart';
import '../widgets/glass_card.dart';
import '../widgets/lifecycle_log_card.dart';
import '../widgets/lifecycle_log_view.dart';
import '../widgets/page_shell.dart';

/// الشاشة الرئيسية: لا تملك متحكماً، لذلك يبقى سجل الأحداث ظاهراً
/// حتى بعد إتلاف متحكم العداد عند مغادرة شاشته.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final logger = Get.find<LifecycleLogger>();
    return PageShell(
      badge: 'GetX',
      title: 'مختبر دورة الحياة',
      subtitle: 'أنشئ المتحكم وأتلفه بالتنقل بين الشاشات، وراقب الأحداث مباشرة',
      children: [
        const IntroCard(
          title: 'كيف تجرّب؟',
          steps: [
            'افتح شاشة العداد: يُنشأ المتحكم فيظهر onInit ثم onReady.',
            'شغّل المؤقت ثم أرسل التطبيق للخلفية وعُد: سيتوقف ويستأنف تلقائياً.',
            'ارجع بزر الرجوع: يُحذف المتحكم فيظهر onClose هنا في السجل.',
          ],
        ),
        GradientButton(
          label: 'فتح شاشة العداد',
          icon: Icons.timer_rounded,
          onPressed: () => Get.toNamed(AppRoutes.counter),
        ),
        Obx(() {
          final len = logger.entries.length; // لتسجيل الاعتماد على القائمة التفاعلية
          return LifecycleLogCard(
            entries: len == 0 ? const [] : logger.entries.toList(),
            onClear: logger.clear,
          );
        }),
        const GlassCard(
          child: LifecycleInfoCard(
            title: 'تحليل دورة حياة GetX',
            items: [
              InfoItem('onInit()', 'تُستدعى فور إنشاء المتحكم (عبر Binding عند فتح الشاشة) وقبل بناء الواجهة.'),
              InfoItem('onReady()', 'بعد رسم أول إطار: مناسبة لطلبات الشبكة والحركات الأولية.'),
              InfoItem('onClose()', 'عند مغادرة الشاشة يحذف GetX المتحكم تلقائياً فنلغي Timer ونزيل المراقب.'),
              InfoItem('Obx', 'يراقب المتغيرات .obs داخله فقط، فيُعاد بناء الجزء المتأثر وحده.'),
              InfoItem('Observer', 'WidgetsBindingObserver يعطي resumed/inactive/paused/hidden/detached.'),
            ],
          ),
        ),
      ],
    );
  }
}
