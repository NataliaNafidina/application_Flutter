import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/core/widgets/app_bottom_nav.dart';

import '../helpers/widget_test_wrapper.dart';

void main() {
  testWidgets('AppBottomNav отображает все пункты навигации', (tester) async {
    await tester.pumpWidget(
      wrapForWidgetTest(
        AppBottomNav(
          currentIndex: 0,
          onTap: (_) {},
        ),
      ),
    );

    expect(find.text('Список'), findsOneWidget);
    expect(find.text('Избранное'), findsOneWidget);
    expect(find.text('Настройки'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('AppBottomNav вызывает onTap при выборе вкладки', (tester) async {
    int? selectedIndex;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: AppBottomNav(
            currentIndex: 0,
            onTap: (index) => selectedIndex = index,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Настройки'));
    await tester.pumpAndSettle();

    expect(selectedIndex, 2);
  });
}
