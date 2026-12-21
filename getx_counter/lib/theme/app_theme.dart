import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color primary = Color(0xFF7F5AF0);
  static const Color secondary = Color(0xFF2CB1BC);
  static const Color gold = Color(0xFFFFC857);
  static const Color success = Color(0xFF2ECC71);
  static const Color danger = Color(0xFFFF5C7A);

  static const List<Color> background = [
    Color(0xFF0F0C29),
    Color(0xFF302B63),
    Color(0xFF1B1A3A),
  ];

  static const LinearGradient accent = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.dark),
        scaffoldBackgroundColor: background.first,
      );
}
