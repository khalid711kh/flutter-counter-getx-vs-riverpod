enum LogKind { controller, app, timer, user }

class LogEntry {
  final DateTime time;
  final LogKind kind;
  final String source;
  final String message;

  const LogEntry({
    required this.time,
    required this.kind,
    required this.source,
    required this.message,
  });

  String get timeLabel {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(time.hour)}:${two(time.minute)}:${two(time.second)}';
  }
}
