import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/features/places/presentation/widgets/place_card.dart';

import '../helpers/test_data.dart';

void main() {
  Widget wrapGolden(Widget child) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFC9A227)),
      ),
      home: Scaffold(
        backgroundColor: const Color(0xFFF5F0E8),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(width: 360, child: child),
        ),
      ),
    );
  }

  group('PlaceCard Golden Tests', () {
    testWidgets('корректное отображение карточки места', (tester) async {
      await tester.pumpWidget(
        wrapGolden(
          PlaceCard(
            place: testPlace,
            isFavorite: false,
            onTap: () {},
            onFavoriteToggle: () {},
          ),
        ),
      );

      await tester.pumpAndSettle();

      await expectLater(
        find.byType(PlaceCard),
        matchesGoldenFile('goldens/place_card_widget.png'),
      );
    });
  });
}
