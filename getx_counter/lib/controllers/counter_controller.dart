import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../models/log_entry.dart';
import 'lifecycle_logger.dart';

/// متحكم العداد: يرث GetxController ويراقب حالة التطبيق عبر WidgetsBindingObserver.
class CounterController extends GetxController with WidgetsBindingObserver {
  final LifecycleLogger _log = Get.find<LifecycleLogger>();

  // ---------- الحالة التفاعلية (Rx) ----------
  final RxInt count = 0.obs;
  final RxInt step = 1.obs;
  final RxInt seconds = 0.obs;
  final RxBool isRunning = false.obs;
  final Rxn<AppLifecycleState> appState = Rxn<AppLifecycleState>();

  Timer? _timer;
  bool _resumeAfterBackground = false;

  // =========================================================
  //                     دورة حياة GetX
  // =========================================================

  /// 1) فور إنشاء المتحكم (Get.put) وقبل بناء أي واجهة تعتمد عليه.
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    _log.add(LogKind.controller, 'onInit', 'تم إنشاء المتحكم وتسجيل مراقب حالة التطبيق');
  }

  /// 2) بعد رسم أول إطار.
  @override
  void onReady() {
    super.onReady();
    _log.add(LogKind.controller, 'onReady', 'الواجهة جاهزة (بعد أول إطار)');
  }

  /// 3) عند حذف المتحكم من الذاكرة (Get.delete / مغادرة المسار).
  @override
  void onClose() {
    _timer?.cancel();
    _timer = null;
    WidgetsBinding.instance.removeObserver(this);
    _log.add(LogKind.controller, 'onClose', 'تم إلغاء المؤقت وإزالة المراقب وحذف المتحكم');
    super.onClose();
  }

  // =========================================================
  //                 حالة التطبيق (Foreground/Background)
  // =========================================================
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    appState.value = state;
    _log.add(LogKind.app, 'AppLifecycle', 'انتقل التطبيق إلى: ${state.name}');

    final goingToBackground =
        state == AppLifecycleState.paused || state == AppLifecycleState.hidden;

    if (goingToBackground && isRunning.value) {
      _resumeAfterBackground = true;
      pauseTimer(auto: true);
    } else if (state == AppLifecycleState.resumed && _resumeAfterBackground) {
      _resumeAfterBackground = false;
      startTimer(auto: true);
    }
  }

  // =========================================================
  //                        العداد
  // =========================================================
  void increment() {
    count.value += step.value;
    _log.add(LogKind.user, 'زيادة', 'القيمة = ${count.value}');
  }

  void decrement() {
    count.value -= step.value;
    _log.add(LogKind.user, 'إنقاص', 'القيمة = ${count.value}');
  }

  void reset() {
    count.value = 0;
    _log.add(LogKind.user, 'تصفير', 'تمت إعادة العداد إلى 0');
  }

  void setStep(int value) {
    step.value = value;
    _log.add(LogKind.user, 'الخطوة', 'أصبحت الخطوة = $value');
  }

  // =========================================================
  //                        المؤقت
  // =========================================================
  void startTimer({bool auto = false}) {
    if (isRunning.value) return;
    isRunning.value = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      seconds.value++;
      count.value += step.value;
    });
    _log.add(LogKind.timer, 'Timer',
        auto ? 'استئناف تلقائي بعد العودة للواجهة' : 'بدأ المؤقت (+${step.value} كل ثانية)');
  }

  void pauseTimer({bool auto = false}) {
    if (!isRunning.value) return;
    _timer?.cancel();
    _timer = null;
    isRunning.value = false;
    _log.add(LogKind.timer, 'Timer',
        auto ? 'إيقاف تلقائي لأن التطبيق ذهب للخلفية' : 'تم إيقاف المؤقت مؤقتاً');
  }

  void toggleTimer() => isRunning.value ? pauseTimer() : startTimer();

  void resetTimer() {
    pauseTimer();
    seconds.value = 0;
    _log.add(LogKind.timer, 'Timer', 'تمت إعادة ضبط المؤقت إلى 00:00');
  }

  // =========================================================
  //      إتلاف المتحكم وإعادة إنشائه (لعرض onClose ثم onInit)
  // =========================================================
  static void recreate() {
    final logger = Get.find<LifecycleLogger>();
    Get.delete<CounterController>(force: true); // ← onClose
    Get.put(CounterController()); //                ← onInit ثم onReady
    logger.generation.value++;
  }
}
