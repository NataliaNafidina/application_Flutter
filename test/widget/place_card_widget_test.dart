import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/features/places/presentation/widgets/place_card.dart';

import '../helpers/test_data.dart';
import '../helpers/widget_test_wrapper.dart';

void main() {
  testWidgets('PlaceCard отображает название и описание места', (tester) async {
    await tester.pumpWidget(
      wrapForWidgetTest(
        PlaceCard(
          place: testPlace,
          isFavorite: false,
          onTap: () {},
          onFavoriteToggle: () {},
        ),
      ),
    );

    expect(find.text(testPlace.name), findsOneWidget);
    expect(find.text(testPlace.shortDescription), findsOneWidget);
  });

  testWidgets('PlaceCard вызывает onFavoriteToggle при нажатии на ♥', (tester) async {
    var toggled = false;

    await tester.pumpWidget(
      wrapForWidgetTest(
        PlaceCard(
          place: testPlace,
          isFavorite: false,
          onTap: () {},
          onFavoriteToggle: () => toggled = true,
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();

    expect(toggled, isTrue);
  });

  testWidgets('PlaceCard вызывает onTap при нажатии на карточку', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      wrapForWidgetTest(
        PlaceCard(
          place: testPlace,
          isFavorite: true,
          onTap: () => tapped = true,
          onFavoriteToggle: () {},
        ),
      ),
    );

    await tester.tap(find.text(testPlace.name));
    await tester.pump();

    expect(tapped, isTrue);
  });

  testWidgets('PlaceCard показывает заполненное сердце в избранном', (tester) async {
    await tester.pumpWidget(
      wrapForWidgetTest(
        PlaceCard(
          place: testPlace,
          isFavorite: true,
          onTap: () {},
          onFavoriteToggle: () {},
        ),
      ),
    );

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });
}
