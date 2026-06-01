import 'package:drift/drift.dart';

class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get iconKey => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('PlaceEntry')
class PlaceEntries extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get categoryId => text().references(Categories, #id)();
  TextColumn get shortDescription => text()();
  TextColumn get fullDescription => text()();
  TextColumn get address => text()();
  TextColumn get imageUrlsJson => text().withDefault(const Constant('[]'))();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Favorites extends Table {
  TextColumn get placeId => text().references(PlaceEntries, #id)();
  IntColumn get addedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {placeId};
}

class SearchHistoryEntries extends Table {
  TextColumn get query => text()();
  IntColumn get searchedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {query};
}
