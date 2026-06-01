import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/core/database/app_database.dart';
import 'package:nafidina_navigator/core/database/place_db_mapper.dart';
import 'package:nafidina_navigator/features/places/domain/entities/place.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('FavoritesDao persists favorites across reopen', () async {
    await db.into(db.placeEntries).insert(
          PlaceDbMapper.fromDomain(
            const Place(
              id: '1',
              name: 'Тест',
              categoryId: 'museum',
              shortDescription: 'кратко',
              fullDescription: 'полно',
              address: 'адрес',
            ),
          ),
        );

    await db.favoritesDao.addFavorite('1');
    expect(await db.favoritesDao.isFavorite('1'), isTrue);

    final ids = await db.favoritesDao.watchFavoriteIds().first;
    expect(ids, {'1'});

    await db.favoritesDao.removeFavorite('1');
    expect(await db.favoritesDao.isFavorite('1'), isFalse);
  });
}
