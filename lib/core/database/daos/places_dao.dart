import 'package:drift/drift.dart';

import '../../../features/places/domain/entities/place.dart' as domain;
import '../../../features/places/domain/places_filter.dart';
import '../app_database.dart';
import '../place_db_mapper.dart';
import '../tables.dart';

part 'places_dao.g.dart';

@DriftAccessor(tables: [PlaceEntries, Categories])
class PlacesDao extends DatabaseAccessor<AppDatabase> with _$PlacesDaoMixin {
  PlacesDao(super.db);

  Stream<List<domain.Place>> watchPlaces({PlacesFilter? filter}) {
    return select(placeEntries).watch().map((rows) {
      var list = rows.map(PlaceDbMapper.toDomain).toList();
      final f = filter;
      if (f != null && f.isActive) {
        final types = f.typeFilter;
        if (types != null && types.isNotEmpty) {
          list = list.where((p) => types.contains(p.categoryId)).toList();
        }
        final name = f.nameFilter?.trim().toLowerCase();
        if (name != null && name.isNotEmpty) {
          list = list
              .where(
                (p) =>
                    p.name.toLowerCase().contains(name) ||
                    p.shortDescription.toLowerCase().contains(name) ||
                    p.address.toLowerCase().contains(name),
              )
              .toList();
        }
      }
      return list;
    });
  }

  Future<domain.Place?> getPlaceById(String id) async {
    final row = await (select(placeEntries)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : PlaceDbMapper.toDomain(row);
  }

  Future<int> countPlaces() async {
    final count = placeEntries.id.count();
    final q = selectOnly(placeEntries)..addColumns([count]);
    final row = await q.getSingle();
    return row.read(count) ?? 0;
  }

  Future<void> upsertPlaces(List<domain.Place> items) async {
    await batch((batch) {
      for (final place in items) {
        batch.insert(
          placeEntries,
          PlaceDbMapper.fromDomain(place),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<void> replaceAllPlaces(List<domain.Place> items) async {
    await transaction(() async {
      await delete(placeEntries).go();
      await upsertPlaces(items);
    });
  }
}
