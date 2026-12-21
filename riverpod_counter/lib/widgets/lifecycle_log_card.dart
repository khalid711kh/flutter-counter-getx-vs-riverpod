import 'package:flutter/material.dart';

import '../models/log_entry.dart';
import '../theme/app_theme.dart';
import 'buttons.dart';
import 'glass_card.dart';
import 'lifecycle_log_view.dart';

/// بطاقة سجل دورة الحياة: قائمة الأحداث + زر مسح (+ زر إتلاف وإعادة إنشاء اختياري).
class LifecycleLogCard extends StatelessWidget {
  const LifecycleLogCard({
    super.key,
    required this.entries,
    required this.onClear,
    this.onRecreate,
  });

  final List<LogEntry> entries;
  final VoidCallback onClear;
  final VoidCallback? onRecreate;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.timeline_rounded, color: AppTheme.secondary),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'سجل دورة الحياة (مباشر)',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LifecycleLogView(entries: entries),
          const SizedBox(height: 14),
          Row(
            children: [
              if (onRecreate != null) ...[
                Expanded(
                  flex: 3,
                  child: SoftButton(
                    label: 'إتلاف وإعادة إنشاء',
                    icon: Icons.autorenew_rounded,
                    color: AppTheme.secondary,
                    onPressed: onRecreate!,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                flex: 2,
                child: SoftButton(
                  label: 'مسح',
                  icon: Icons.delete_sweep_rounded,
                  color: AppTheme.danger,
                  onPressed: onClear,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// بطاقة "كيف تجرّب؟" بخطوات مرقّمة.
class IntroCard extends StatelessWidget {
  const IntroCard({super.key, required this.title, required this.steps});

  final String title;
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.flag_rounded, color: AppTheme.gold),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(shape: BoxShape.circle, gradient: AppTheme.accent),
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        steps[i],
                        style: TextStyle(color: Colors.white.withAlpha(205), fontSize: 13.5, height: 1.55),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
