import 'package:flutter/widgets.dart';

/// حالة غير قابلة للتعديل (Immutable): كل تغيير ينتج نسخة جديدة عبر copyWith.
@immutable
class CounterState {
  final int value;
  final int step;
  final int seconds;
  final bool isRunning;
  final AppLifecycleState? appState;

  const CounterState({
    this.value = 0,
    this.step = 1,
    this.seconds = 0,
    this.isRunning = false,
    this.appState,
  });

  CounterState copyWith({
    int? value,
    int? step,
    int? seconds,
    bool? isRunning,
    AppLifecycleState? appState,
  }) {
    return CounterState(
      value: value ?? this.value,
      step: step ?? this.step,
      seconds: seconds ?? this.seconds,
      isRunning: isRunning ?? this.isRunning,
      appState: appState ?? this.appState,
    );
  }
}
