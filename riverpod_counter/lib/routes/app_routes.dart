import 'package:flutter/material.dart';

import '../views/counter_page.dart';
import '../views/home_page.dart';

abstract class AppRoutes {
  static const String home = '/';
  static const String counter = '/counter';

  static Map<String, WidgetBuilder> get table => {
        home: (_) => const HomePage(),
        counter: (_) => const CounterPage(),
      };
}
