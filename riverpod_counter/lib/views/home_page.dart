import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/log_notifier.dart';
import '../routes/app_routes.dart';
import '../widgets/buttons.dart';
import '../widgets/glass_card.dart';
import '../widgets/lifecycle_log_card.dart';
import '../widgets/lifecycle_log_view.dart';
import '../widgets/page_shell.dart';

/// الشاشة الرئيسية: لا تراقب counterProvider، لذلك يُتلف عند مغادرة شاشة العداد
/// ويبقى سجل الأحداث (logProvider دائم) ظاهراً هنا.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logs = ref.watch(logProvider);
    return PageShell(
      badge: 'Riverpod 2.x',
      title: 'مختبر دورة الحياة',
      subtitle: 'أنشئ المزوّد وأتلفه بالتنقل بين الشاشات، وراقب الأحداث مباشرة',
      children: [
        const IntroCard(
          title: 'كيف تجرّب؟',
          steps: [
            'افتح شاشة العداد: يُنشأ المزوّد فيظهر build() ثم postFrame.',
            'شغّل المؤقت ثم أرسل التطبيق للخلفية وعُد: سيتوقف ويستأنف تلقائياً.',
            'ارجع بزر الرجوع: يُتلف المزوّد (autoDispose) فيظهر ref.onDispose هنا في السجل.',
          ],
        ),
        GradientButton(
          label: 'فتح شاشة العداد',
          icon: Icons.timer_rounded,
          onPressed: () => Navigator.of(context).pushNamed(AppRoutes.counter),
        ),
        LifecycleLogCard(
          entries: logs,
          onClear: () => ref.read(logProvider.notifier).clear(),
        ),
        const GlassCard(
          child: LifecycleInfoCard(
            title: 'تحليل دورة حياة Riverpod',
            items: [
              InfoItem('build()', 'تُستدعى عند أول قراءة للمزوّد (≈ onInit) وتُعاد بعد ref.invalidate؛ تُرجع الحالة الابتدائية.'),
              InfoItem('postFrame', 'لا يوجد onReady؛ نستخدم addPostFrameCallback للتنفيذ بعد أول إطار.'),
              InfoItem('autoDispose', 'عند مغادرة الشاشة لا يبقى مستمع فيُتلف المزوّد تلقائياً وتُنفَّذ ref.onDispose.'),
              InfoItem('ref.watch / select', 'يعيد بناء الـConsumerWidget عند تغيّر الحالة؛ select يحصر ذلك بالجزء المطلوب.'),
              InfoItem('Observer', 'WidgetsBindingObserver داخل Notifier يعطي resumed/inactive/paused/hidden/detached.'),
            ],
          ),
        ),
      ],
    );
  }
}
