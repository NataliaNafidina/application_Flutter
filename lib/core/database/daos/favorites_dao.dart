import 'package:drift/drift.dart';

import '../../../features/places/domain/entities/place.dart' as domain;
import '../app_database.dart';
import '../place_db_mapper.dart';
import '../tables.dart';

part 'favorites_dao.g.dart';

@DriftAccessor(tables: [Favorites, PlaceEntries])
class FavoritesDao extends DatabaseAccessor<AppDatabase>
    with _$FavoritesDaoMixin {
  FavoritesDao(super.db);

  Stream<Set<String>> watchFavoriteIds() {
    return select(favorites).watch().map(
          (rows) => rows.map((r) => r.placeId).toSet(),
        );
  }

  Stream<List<domain.Place>> watchFavoritePlaces() {
    final query = select(favorites).join([
      innerJoin(placeEntries, placeEntries.id.equalsExp(favorites.placeId)),
    ]);
    return query.watch().map(
          (rows) => rows
              .map((row) => PlaceDbMapper.toDomain(row.readTable(placeEntries)))
              .toList(),
        );
  }

  Future<bool> isFavorite(String placeId) async {
    final row = await (select(favorites)
          ..where((t) => t.placeId.equals(placeId)))
        .getSingleOrNull();
    return row != null;
  }

  Future<void> addFavorite(String placeId) async {
    await into(favorites).insert(
      FavoritesCompanion.insert(
        placeId: placeId,
        addedAt: DateTime.now().millisecondsSinceEpoch,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<void> removeFavorite(String placeId) async {
    await (delete(favorites)..where((t) => t.placeId.equals(placeId))).go();
  }
}
