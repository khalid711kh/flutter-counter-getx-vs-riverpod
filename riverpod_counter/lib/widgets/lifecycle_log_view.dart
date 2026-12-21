import 'package:flutter/material.dart';

import '../models/log_entry.dart';
import '../theme/app_theme.dart';

Color kindColor(LogKind k) {
  switch (k) {
    case LogKind.controller:
      return AppTheme.primary;
    case LogKind.app:
      return AppTheme.secondary;
    case LogKind.timer:
      return AppTheme.gold;
    case LogKind.user:
      return AppTheme.success;
  }
}

class LifecycleLogView extends StatelessWidget {
  const LifecycleLogView({super.key, required this.entries});
  final List<LogEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(60),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withAlpha(25)),
      ),
      child: entries.isEmpty
          ? Center(
              child: Text('لا توجد أحداث بعد', style: TextStyle(color: Colors.white.withAlpha(120))),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: entries.length,
              separatorBuilder: (_, __) => Divider(height: 14, color: Colors.white.withAlpha(18)),
              itemBuilder: (_, i) => _Row(entry: entries[i]),
            ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.entry});
  final LogEntry entry;

  @override
  Widget build(BuildContext context) {
    final c = kindColor(entry.kind);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 5),
          width: 8,
          height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: c),
        ),
        const SizedBox(width: 8),
        Text(
          entry.timeLabel,
          textDirection: TextDirection.ltr,
          style: TextStyle(fontSize: 11.5, color: Colors.white.withAlpha(120), height: 1.7),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(color: c.withAlpha(35), borderRadius: BorderRadius.circular(8)),
          child: Text(
            entry.source,
            textDirection: TextDirection.ltr,
            style: TextStyle(fontSize: 11.5, color: c, fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            entry.message,
            style: TextStyle(fontSize: 12.5, height: 1.5, color: Colors.white.withAlpha(215)),
          ),
        ),
      ],
    );
  }
}

class InfoItem {
  final String code;
  final String text;
  const InfoItem(this.code, this.text);
}

class LifecycleInfoCard extends StatelessWidget {
  const LifecycleInfoCard({super.key, required this.title, required this.items});
  final String title;
  final List<InfoItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.menu_book_rounded, color: AppTheme.gold),
            const SizedBox(width: 10),
            Expanded(
              child: Text(title,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final it in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppTheme.gold.withAlpha(30),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(it.code,
                      textDirection: TextDirection.ltr,
                      style: const TextStyle(
                          color: AppTheme.gold, fontSize: 12, fontWeight: FontWeight.w800, fontFamily: 'monospace')),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(it.text,
                      style: TextStyle(color: Colors.white.withAlpha(200), fontSize: 13, height: 1.55)),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
