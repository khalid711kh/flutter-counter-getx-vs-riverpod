import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class TimerStatus extends StatelessWidget {
  const TimerStatus({super.key, required this.seconds, required this.isRunning});
  final int seconds;
  final bool isRunning;

  String get _label {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(seconds ~/ 60)}:${two(seconds % 60)}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          _label,
          textDirection: TextDirection.ltr,
          style: const TextStyle(
            fontSize: 54,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isRunning ? AppTheme.success : Colors.white38,
                boxShadow: isRunning ? [BoxShadow(color: AppTheme.success.withAlpha(150), blurRadius: 10)] : null,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              isRunning ? 'المؤقت يعمل' : 'المؤقت متوقف',
              style: TextStyle(color: Colors.white.withAlpha(190), fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ],
    );
  }
}

class AppStateBadge extends StatelessWidget {
  const AppStateBadge({super.key, required this.state});
  final AppLifecycleState? state;

  @override
  Widget build(BuildContext context) {
    final info = _info(state);
    return Row(
      children: [
        Icon(Icons.phone_android_rounded, color: Colors.white.withAlpha(170)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'حالة التطبيق',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.white.withAlpha(200), fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: info.$2.withAlpha(35),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: info.$2.withAlpha(120)),
          ),
          child: Text(info.$1, style: TextStyle(color: info.$2, fontWeight: FontWeight.w800, fontSize: 13)),
        ),
      ],
    );
  }

  (String, Color) _info(AppLifecycleState? s) {
    switch (s) {
      case AppLifecycleState.resumed:
        return ('resumed · نشط', AppTheme.success);
      case AppLifecycleState.inactive:
        return ('inactive · غير نشط', AppTheme.gold);
      case AppLifecycleState.paused:
        return ('paused · في الخلفية', AppTheme.danger);
      case AppLifecycleState.hidden:
        return ('hidden · مخفي', AppTheme.danger);
      case AppLifecycleState.detached:
        return ('detached · منفصل', AppTheme.danger);
      case null:
        return ('resumed · نشط', AppTheme.success);
    }
  }
}
