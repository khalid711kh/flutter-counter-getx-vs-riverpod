import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:getx_counter/controllers/counter_controller.dart';
import 'package:getx_counter/controllers/lifecycle_logger.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late LifecycleLogger logger;
  late CounterController c;

  setUp(() {
    Get.testMode = true;
    logger = Get.put(LifecycleLogger());
    c = Get.put(CounterController());
  });

  tearDown(() {
    Get.reset();
  });

  bool logged(String source) => logger.entries.any((e) => e.source == source);

  test('onInit يسجّل الحدث عند إنشاء المتحكم', () {
    expect(logged('onInit'), isTrue);
  });

  test('الزيادة والإنقاص والتصفير تحترم الخطوة', () {
    c.setStep(5);
    c.increment();
    c.increment();
    expect(c.count.value, 10);
    c.decrement();
    expect(c.count.value, 5);
    c.reset();
    expect(c.count.value, 0);
  });

  testWidgets('المؤقت يزيد العداد كل ثانية ويتوقف عند الإيقاف', (tester) async {
    c.startTimer();
    expect(c.isRunning.value, isTrue);

    await tester.pump(const Duration(seconds: 3));
    expect(c.seconds.value, 3);
    expect(c.count.value, 3);

    c.pauseTimer();
    await tester.pump(const Duration(seconds: 2));
    expect(c.seconds.value, 3);
    expect(c.isRunning.value, isFalse);
  });

  testWidgets('الذهاب للخلفية يوقف المؤقت والعودة تستأنفه', (tester) async {
    c.startTimer();

    c.didChangeAppLifecycleState(AppLifecycleState.paused);
    expect(c.isRunning.value, isFalse);
    expect(c.appState.value, AppLifecycleState.paused);

    c.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(c.isRunning.value, isTrue);

    c.pauseTimer(); // لا نترك Timer معلّقاً عند نهاية الاختبار
  });

  test('onClose يُسجَّل عند حذف المتحكم', () {
    Get.delete<CounterController>(force: true);
    expect(logged('onClose'), isTrue);
  });
}
