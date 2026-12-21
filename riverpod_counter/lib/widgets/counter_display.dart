import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CounterDisplay extends StatelessWidget {
  const CounterDisplay({super.key, required this.value});
  final int value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        transitionBuilder: (child, anim) => ScaleTransition(
          scale: Tween<double>(begin: 0.7, end: 1).animate(anim),
          child: FadeTransition(opacity: anim, child: child),
        ),
        child: ShaderMask(
          key: ValueKey<int>(value),
          shaderCallback: (rect) => AppTheme.accent.createShader(rect),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '$value',
              textDirection: TextDirection.ltr,
              style: const TextStyle(
                fontSize: 88,
                height: 1.2,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class StepSelector extends StatelessWidget {
  const StepSelector({
    super.key,
    required this.value,
    required this.onChanged,
    this.options = const [1, 5, 10],
  });

  final int value;
  final ValueChanged<int> onChanged;
  final List<int> options;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('الخطوة', style: TextStyle(color: Colors.white.withAlpha(170))),
        const SizedBox(width: 12),
        for (final o in options)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: GestureDetector(
              onTap: () => onChanged(o),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                decoration: BoxDecoration(
                  gradient: o == value ? AppTheme.accent : null,
                  color: o == value ? null : Colors.white.withAlpha(20),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withAlpha(o == value ? 0 : 40)),
                ),
                child: Text(
                  '$o',
                  textDirection: TextDirection.ltr,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
