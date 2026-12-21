import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../controllers/lifecycle_logger.dart';
import '../theme/app_theme.dart';
import '../widgets/buttons.dart';
import '../widgets/counter_display.dart';
import '../widgets/glass_card.dart';
import '../widgets/lifecycle_log_card.dart';
import '../widgets/lifecycle_log_view.dart';
import '../widgets/page_shell.dart';
import '../widgets/timer_status.dart';

class CounterPage extends GetView<CounterController> {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final logger = Get.find<LifecycleLogger>();
    return PageShell(
      onBack: () => Get.back(),
      badge: 'GetX',
      title: 'العداد التفاعلي',
      subtitle: 'GetxController + Obx — تحكم كامل، مؤقت قابل للإيقاف، وتحليل حيّ لدورة الحياة',
      children: [
        // يعيد ربط المتحكم الجديد فقط عند "إتلاف وإعادة الإنشاء"
        Obx(() {
          logger.generation.value;
          return _Body(c: controller, logger: logger);
        }),
      ],
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.c, required this.logger});
  final CounterController c;
  final LifecycleLogger logger;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ------------------ العداد ------------------
        GlassCard(
          child: Column(
            children: [
              Obx(() => CounterDisplay(value: c.count.value)),
              const SizedBox(height: 8),
              Obx(() => StepSelector(value: c.step.value, onChanged: c.setStep)),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RoundIconButton(icon: Icons.remove_rounded, onPressed: c.decrement),
                  const SizedBox(width: 18),
                  RoundIconButton(icon: Icons.refresh_rounded, size: 52, onPressed: c.reset),
                  const SizedBox(width: 18),
                  RoundIconButton(icon: Icons.add_rounded, filled: true, onPressed: c.increment),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ------------------ المؤقت ------------------
        GlassCard(
          child: Column(
            children: [
              Obx(() => TimerStatus(seconds: c.seconds.value, isRunning: c.isRunning.value)),
              const SizedBox(height: 6),
              Text(
                'يزيد العداد تلقائياً كل ثانية بمقدار الخطوة، ويتوقف تلقائياً عند ذهاب التطبيق للخلفية.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white.withAlpha(140), fontSize: 12.5, height: 1.6),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Obx(() => c.isRunning.value
                        ? GradientButton(
                            label: 'إيقاف مؤقت',
                            icon: Icons.pause_rounded,
                            gradient: const LinearGradient(colors: [AppTheme.gold, Color(0xFFFF9F43)]),
                            onPressed: c.toggleTimer,
                          )
                        : GradientButton(
                            label: 'بدء المؤقت',
                            icon: Icons.play_arrow_rounded,
                            onPressed: c.toggleTimer,
                          )),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: SoftButton(label: 'ضبط', icon: Icons.restart_alt_rounded, onPressed: c.resetTimer),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ------------------ حالة التطبيق ------------------
        GlassCard(
          padding: const EdgeInsets.all(16),
          child: Obx(() => AppStateBadge(state: c.appState.value)),
        ),
        const SizedBox(height: 16),

        // ------------------ سجل دورة الحياة ------------------
        Obx(() {
          final len = logger.entries.length; // لتسجيل الاعتماد على القائمة التفاعلية
          return LifecycleLogCard(
            entries: len == 0 ? const [] : logger.entries.toList(),
            onClear: logger.clear,
            onRecreate: CounterController.recreate,
          );
        }),
        const SizedBox(height: 16),

        // ------------------ التحليل ------------------
        const GlassCard(
          child: LifecycleInfoCard(
            title: 'تحليل دورة حياة GetX',
            items: [
              InfoItem('onInit()', 'تُستدعى فور Get.put قبل بناء الواجهة: نهيّئ الحالة ونسجّل مراقب حالة التطبيق.'),
              InfoItem('onReady()', 'بعد رسم أول إطار: مناسبة لطلبات الشبكة والحركات الأولية.'),
              InfoItem('onClose()', 'عند حذف المتحكم (Get.delete أو مغادرة المسار): نلغي Timer ونزيل المراقب لمنع التسريب.'),
              InfoItem('Obx', 'يراقب المتغيرات .obs داخله فقط، فيُعاد بناء الجزء المتأثر وحده.'),
              InfoItem('Observer', 'WidgetsBindingObserver يعطي resumed/inactive/paused/hidden/detached لإيقاف المؤقت في الخلفية.'),
            ],
          ),
        ),
      ],
    );
  }
}
