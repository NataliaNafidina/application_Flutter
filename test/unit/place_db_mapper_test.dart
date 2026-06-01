import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/core/database/app_database.dart';
import 'package:nafidina_navigator/core/database/place_db_mapper.dart';

import '../helpers/test_data.dart';

/// Аналог FavoritePlaceFromDbConverter / FavoritePlaceToDbConverter (ЛР5).
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('PlaceDbMapper — FavoritePlaceFromDbConverter', () {
    test('toDomain восстанавливает поля места из строки БД', () async {
      await db.into(db.placeEntries).insert(
            PlaceDbMapper.fromDomain(testPlace),
          );

      final row = await (db.select(db.placeEntries)
            ..where((t) => t.id.equals('1')))
          .getSingle();

      final place = PlaceDbMapper.toDomain(row);

      expect(place.id, testPlace.id);
      expect(place.name, testPlace.name);
      expect(place.categoryId, testPlace.categoryId);
      expect(place.imageUrls, testPlace.imageUrls);
    });

    test('toDomain возвращает пустой список url при битом JSON', () async {
      await db.into(db.placeEntries).insert(
            PlaceEntriesCompanion.insert(
              id: 'x',
              name: 'X',
              categoryId: 'museum',
              shortDescription: 's',
              fullDescription: 'f',
              address: 'a',
              imageUrlsJson: const Value('not-json'),
              updatedAt: 0,
            ),
          );

      final row = await db.select(db.placeEntries).getSingle();
      expect(PlaceDbMapper.toDomain(row).imageUrls, isEmpty);
    });
  });

  group('PlaceDbMapper — FavoritePlaceToDbConverter', () {
    test('fromDomain сохраняет место, читаемое из БД', () async {
      await db.into(db.placeEntries).insert(
            PlaceDbMapper.fromDomain(testPlace),
          );

      final count = await db.placesDao.countPlaces();
      expect(count, 1);

      final loaded = await db.placesDao.getPlaceById('1');
      expect(loaded?.name, testPlace.name);
      expect(loaded?.fullDescription, testPlace.fullDescription);
    });
  });
}
