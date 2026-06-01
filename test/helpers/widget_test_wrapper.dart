import 'package:flutter/material.dart';

/// Обёртка для widget/golden тестов без сетевых шрифтов.
Widget wrapForWidgetTest(Widget child) {
  return MaterialApp(
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFC9A227)),
    ),
    home: Scaffold(
      body: Center(child: child),
    ),
  );
}
