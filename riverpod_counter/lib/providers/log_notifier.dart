import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/log_entry.dart';

/// سجل الأحداث: Notifier دائم (غير autoDispose) يبقى حياً حتى بعد
/// إتلاف مزوّد العداد، ليظهر فيه ref.onDispose ثم build من جديد.
class LogNotifier extends Notifier<List<LogEntry>> {
  @override
  List<LogEntry> build() => const [];

  void add(LogKind kind, String source, String message) {
    final entry = LogEntry(time: DateTime.now(), kind: kind, source: source, message: message);
    state = [entry, ...state].take(60).toList();
    debugPrint('[Riverpod][$source] $message');
  }

  void clear() => state = const [];
}

final logProvider = NotifierProvider<LogNotifier, List<LogEntry>>(LogNotifier.new);
