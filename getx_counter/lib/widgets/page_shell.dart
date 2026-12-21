import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// هيكل الصفحة: خلفية متدرجة + هالات ضوئية + رأس + قائمة بطاقات.
class PageShell extends StatelessWidget {
  const PageShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.children,
    this.onBack,
  });

  final String title;
  final String subtitle;
  final String badge;
  final List<Widget> children;

  /// عند تمريره يظهر زر رجوع في أعلى الصفحة.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: AppTheme.background,
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
          ),
          const Positioned(top: -80, left: -60, child: _Orb(size: 260, color: AppTheme.primary)),
          const Positioned(bottom: -100, right: -70, child: _Orb(size: 300, color: AppTheme.secondary)),
          const Positioned(top: 300, right: -40, child: _Orb(size: 120, color: AppTheme.gold)),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    children: [
                      if (onBack != null)
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: IconButton(
                            onPressed: onBack,
                            tooltip: 'رجوع',
                            icon: const Icon(Icons.arrow_back_ios_new_rounded),
                            color: Colors.white70,
                          ),
                        ),
                      _Header(title: title, subtitle: subtitle, badge: badge),
                      const SizedBox(height: 20),
                      for (var i = 0; i < children.length; i++) ...[
                        if (i > 0) const SizedBox(height: 16),
                        children[i],
                      ],
                      const SizedBox(height: 22),
                      Text(
                        'إعداد الطالب: خالد نصر الطهيف',
                        style: TextStyle(fontSize: 12, color: Colors.white.withAlpha(95)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title, required this.subtitle, required this.badge});
  final String title;
  final String subtitle;
  final String badge;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
          decoration: BoxDecoration(
            gradient: AppTheme.accent,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [BoxShadow(color: AppTheme.primary.withAlpha(120), blurRadius: 22)],
          ),
          child: Text(
            badge,
            textDirection: TextDirection.ltr,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 1.2),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, height: 1.6, color: Colors.white.withAlpha(165)),
        ),
      ],
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color.withAlpha(120), color.withAlpha(0)]),
      ),
    );
  }
}
