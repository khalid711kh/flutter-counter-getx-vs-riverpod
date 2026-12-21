import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_counter/providers/counter_notifier.dart';
import 'package:riverpod_counter/providers/log_notifier.dart';

/// autoDispose: نبقي مستمعاً فارغاً حتى لا يُتلف المزوّد أثناء الاختبار.
ProviderContainer makeContainer() {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  container.listen(counterProvider, (_, __) {});
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('الزيادة والإنقاص والتصفير تحترم الخطوة', () {
    final container = makeContainer();
    final n = container.read(counterProvider.notifier);

    n.setStep(5);
    n.increment();
    n.increment();
    expect(container.read(counterProvider).value, 10);
    n.decrement();
    expect(container.read(counterProvider).value, 5);
    n.reset();
    expect(container.read(counterProvider).value, 0);
  });

  test('build() يسجّل الحدث', () async {
    final container = makeContainer();
    await Future<void>.delayed(Duration.zero); // الكتابة في السجل تتم عبر microtask
    final logs = container.read(logProvider);
    expect(logs.any((e) => e.source == 'build()'), isTrue);
  });

  test('ref.invalidate يُنفّذ ref.onDispose ثم build من جديد', () async {
    final container = makeContainer();
    await Future<void>.delayed(Duration.zero);

    container.read(counterProvider.notifier).increment();
    container.invalidate(counterProvider);
    expect(container.read(counterProvider).value, 0); // حالة جديدة
    await Future<void>.delayed(Duration.zero);

    final sources = container.read(logProvider).map((e) => e.source).toList();
    expect(sources.contains('ref.onDispose'), isTrue);
    expect(sources.where((s) => s == 'build()').length, 2);
  });

  testWidgets('المؤقت يزيد العداد كل ثانية ويتوقف عند الإيقاف', (tester) async {
    final container = makeContainer();
    final n = container.read(counterProvider.notifier);

    n.startTimer();
    await tester.pump(const Duration(seconds: 3));
    expect(container.read(counterProvider).seconds, 3);
    expect(container.read(counterProvider).value, 3);

    n.pauseTimer();
    await tester.pump(const Duration(seconds: 2));
    expect(container.read(counterProvider).seconds, 3);
    expect(container.read(counterProvider).isRunning, isFalse);
  });

  testWidgets('الذهاب للخلفية يوقف المؤقت والعودة تستأنفه', (tester) async {
    final container = makeContainer();
    final n = container.read(counterProvider.notifier);

    n.startTimer();
    n.didChangeAppLifecycleState(AppLifecycleState.paused);
    expect(container.read(counterProvider).isRunning, isFalse);
    expect(container.read(counterProvider).appState, AppLifecycleState.paused);

    n.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(container.read(counterProvider).isRunning, isTrue);

    n.pauseTimer(); // لا نترك Timer معلّقاً عند نهاية الاختبار
  });
}
