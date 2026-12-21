import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/log_entry.dart';
import 'counter_state.dart';
import 'log_notifier.dart';

/// AutoDisposeNotifier (أسلوب Riverpod 2.x الحديث، بديل StateNotifier).
/// autoDispose: يُتلف المزوّد تلقائياً عندما لا يبقى أي مستمع (مغادرة الشاشة).
/// يراقب حالة التطبيق عبر WidgetsBindingObserver.
class CounterNotifier extends AutoDisposeNotifier<CounterState> with WidgetsBindingObserver {
  Timer? _timer;
  bool _resumeAfterBackground = false;
  late LogNotifier _logger; // ليس final: قد تُستدعى build أكثر من مرة

  // =========================================================
  //                    دورة حياة Riverpod
  // =========================================================

  /// ≈ onInit: تُستدعى عند أول قراءة للمزوّد، وتُعاد بعد ref.invalidate.
  @override
  CounterState build() {
    _logger = ref.read(logProvider.notifier);
    _timer = null;
    _resumeAfterBackground = false;
    WidgetsBinding.instance.addObserver(this);

    /// ≈ onClose: تُنفَّذ عند إتلاف المزوّد (invalidate / dispose).
    ref.onDispose(() {
      _timer?.cancel();
      _timer = null;
      WidgetsBinding.instance.removeObserver(this);
      _log(LogKind.controller, 'ref.onDispose', 'تم إلغاء المؤقت وإزالة المراقب وإتلاف المزوّد');
    });

    _log(LogKind.controller, 'build()', 'تم إنشاء الحالة الابتدائية وتسجيل مراقب حالة التطبيق');

    /// ≈ onReady: لا يوجد مقابل مباشر، نستخدم أول إطار.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _log(LogKind.controller, 'postFrame', 'الواجهة جاهزة (بعد أول إطار) ≈ onReady');
    });

    return const CounterState();
  }

  /// نؤجّل الكتابة في مزوّد آخر إلى microtask لأن Riverpod يمنع
  /// تعديل مزوّدات أخرى أثناء build أو الإتلاف.
  void _log(LogKind kind, String source, String message) {
    final logger = _logger;
    Future.microtask(() {
      try {
        logger.add(kind, source, message);
      } catch (_) {
        // الحاوية أُتلفت (إغلاق التطبيق) — لا شيء نفعله.
      }
    });
  }

  // =========================================================
  //                 حالة التطبيق (Foreground/Background)
  // =========================================================
  @override
  void didChangeAppLifecycleState(AppLifecycleState appState) {
    state = state.copyWith(appState: appState);
    _log(LogKind.app, 'AppLifecycle', 'انتقل التطبيق إلى: ${appState.name}');

    final goingToBackground =
        appState == AppLifecycleState.paused || appState == AppLifecycleState.hidden;

    if (goingToBackground && state.isRunning) {
      _resumeAfterBackground = true;
      pauseTimer(auto: true);
    } else if (appState == AppLifecycleState.resumed && _resumeAfterBackground) {
      _resumeAfterBackground = false;
      startTimer(auto: true);
    }
  }

  // =========================================================
  //                        العداد
  // =========================================================
  void increment() {
    state = state.copyWith(value: state.value + state.step);
    _log(LogKind.user, 'زيادة', 'القيمة = ${state.value}');
  }

  void decrement() {
    state = state.copyWith(value: state.value - state.step);
    _log(LogKind.user, 'إنقاص', 'القيمة = ${state.value}');
  }

  void reset() {
    state = state.copyWith(value: 0);
    _log(LogKind.user, 'تصفير', 'تمت إعادة العداد إلى 0');
  }

  void setStep(int step) {
    state = state.copyWith(step: step);
    _log(LogKind.user, 'الخطوة', 'أصبحت الخطوة = $step');
  }

  // =========================================================
  //                        المؤقت
  // =========================================================
  void startTimer({bool auto = false}) {
    if (state.isRunning) return;
    state = state.copyWith(isRunning: true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      state = state.copyWith(
        seconds: state.seconds + 1,
        value: state.value + state.step,
      );
    });
    _log(LogKind.timer, 'Timer',
        auto ? 'استئناف تلقائي بعد العودة للواجهة' : 'بدأ المؤقت (+${state.step} كل ثانية)');
  }

  void pauseTimer({bool auto = false}) {
    if (!state.isRunning) return;
    _timer?.cancel();
    _timer = null;
    state = state.copyWith(isRunning: false);
    _log(LogKind.timer, 'Timer',
        auto ? 'إيقاف تلقائي لأن التطبيق ذهب للخلفية' : 'تم إيقاف المؤقت مؤقتاً');
  }

  void toggleTimer() => state.isRunning ? pauseTimer() : startTimer();

  void resetTimer() {
    pauseTimer();
    state = state.copyWith(seconds: 0);
    _log(LogKind.timer, 'Timer', 'تمت إعادة ضبط المؤقت إلى 00:00');
  }
}

final counterProvider =
    NotifierProvider.autoDispose<CounterNotifier, CounterState>(CounterNotifier.new);
