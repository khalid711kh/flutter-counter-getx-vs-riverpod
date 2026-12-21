import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../models/log_entry.dart';

/// خدمة دائمة (permanent) تحتفظ بسجل الأحداث حتى بعد حذف المتحكم،
/// ليظهر في السجل حدث onClose ثم onInit عند إعادة الإنشاء.
class LifecycleLogger extends GetxService {
  final RxList<LogEntry> entries = <LogEntry>[].obs;

  /// يزداد عند إعادة إنشاء المتحكم لإجبار الواجهة على ربط المتحكم الجديد.
  final RxInt generation = 0.obs;

  void add(LogKind kind, String source, String message) {
    entries.insert(
      0,
      LogEntry(time: DateTime.now(), kind: kind, source: source, message: message),
    );
    if (entries.length > 60) entries.removeLast();
    debugPrint('[GetX][$source] $message');
  }

  void clear() => entries.clear();
}
