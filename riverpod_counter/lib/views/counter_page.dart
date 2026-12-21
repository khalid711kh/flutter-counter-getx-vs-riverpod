import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/counter_notifier.dart';
import '../providers/log_notifier.dart';
import '../theme/app_theme.dart';
import '../widgets/buttons.dart';
import '../widgets/counter_display.dart';
import '../widgets/glass_card.dart';
import '../widgets/lifecycle_log_card.dart';
import '../widgets/lifecycle_log_view.dart';
import '../widgets/page_shell.dart';
import '../widgets/timer_status.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageShell(
      onBack: () => Navigator.of(context).maybePop(),
      badge: 'Riverpod 2.x',
      title: 'العداد التفاعلي',
      subtitle: 'Notifier + ConsumerWidget — تحكم كامل، مؤقت قابل للإيقاف، وتحليل حيّ لدورة الحياة',
      children: const [
        _CounterCard(),
        _TimerCard(),
        _AppStateCard(),
        _LogCard(),
        _InfoCard(),
      ],
    );
  }
}

// ------------------ العداد ------------------
class _CounterCard extends ConsumerWidget {
  const _CounterCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // select: لا يُعاد بناء البطاقة إلا إذا تغيّرت value أو step فقط
    final value = ref.watch(counterProvider.select((s) => s.value));
    final step = ref.watch(counterProvider.select((s) => s.step));
    final notifier = ref.read(counterProvider.notifier);

    return GlassCard(
      child: Column(
        children: [
          CounterDisplay(value: value),
          const SizedBox(height: 8),
          StepSelector(value: step, onChanged: notifier.setStep),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RoundIconButton(icon: Icons.remove_rounded, onPressed: notifier.decrement),
              const SizedBox(width: 18),
              RoundIconButton(icon: Icons.refresh_rounded, size: 52, onPressed: notifier.reset),
              const SizedBox(width: 18),
              RoundIconButton(icon: Icons.add_rounded, filled: true, onPressed: notifier.increment),
            ],
          ),
        ],
      ),
    );
  }
}

// ------------------ المؤقت ------------------
class _TimerCard extends ConsumerWidget {
  const _TimerCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seconds = ref.watch(counterProvider.select((s) => s.seconds));
    final isRunning = ref.watch(counterProvider.select((s) => s.isRunning));
    final notifier = ref.read(counterProvider.notifier);

    return GlassCard(
      child: Column(
        children: [
          TimerStatus(seconds: seconds, isRunning: isRunning),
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
                child: isRunning
                    ? GradientButton(
                        label: 'إيقاف مؤقت',
                        icon: Icons.pause_rounded,
                        gradient: const LinearGradient(colors: [AppTheme.gold, Color(0xFFFF9F43)]),
                        onPressed: notifier.toggleTimer,
                      )
                    : GradientButton(
                        label: 'بدء المؤقت',
                        icon: Icons.play_arrow_rounded,
                        onPressed: notifier.toggleTimer,
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: SoftButton(label: 'ضبط', icon: Icons.restart_alt_rounded, onPressed: notifier.resetTimer),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ------------------ حالة التطبيق ------------------
class _AppStateCard extends ConsumerWidget {
  const _AppStateCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(counterProvider.select((s) => s.appState));
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: AppStateBadge(state: appState),
    );
  }
}

// ------------------ سجل دورة الحياة ------------------
class _LogCard extends ConsumerWidget {
  const _LogCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logs = ref.watch(logProvider);
    return LifecycleLogCard(
      entries: logs,
      onClear: () => ref.read(logProvider.notifier).clear(),
      // invalidate ← ref.onDispose ثم build من جديد
      onRecreate: () => ref.invalidate(counterProvider),
    );
  }
}

// ------------------ التحليل ------------------
class _InfoCard extends StatelessWidget {
  const _InfoCard();

  @override
  Widget build(BuildContext context) {
    return const GlassCard(
      child: LifecycleInfoCard(
        title: 'تحليل دورة حياة Riverpod',
        items: [
          InfoItem('build()', 'تُستدعى عند أول قراءة للمزوّد (≈ onInit) وتُعاد بعد ref.invalidate؛ تُرجع الحالة الابتدائية.'),
          InfoItem('postFrame', 'لا يوجد onReady؛ نستخدم addPostFrameCallback للتنفيذ بعد أول إطار.'),
          InfoItem('ref.onDispose', 'تُنفَّذ عند إتلاف المزوّد (≈ onClose): نلغي Timer ونزيل المراقب. وautoDispose يُتلفه عند مغادرة الشاشة.'),
          InfoItem('ref.watch / select', 'يعيد بناء الـConsumerWidget عند تغيّر الحالة؛ select يحصر ذلك بالجزء المطلوب فقط.'),
          InfoItem('Observer', 'WidgetsBindingObserver داخل Notifier يعطي حالات التطبيق لإيقاف المؤقت في الخلفية.'),
        ],
      ),
    );
  }
}
