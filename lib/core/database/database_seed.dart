import 'package:drift/drift.dart';

import '../../features/places/data/catalog/places_catalog.dart';
import 'app_database.dart';

abstract final class DatabaseSeed {
  static Future<void> seedCategories(AppDatabase db) async {
    final existing = await db.select(db.categories).get();
    if (existing.isNotEmpty) return;

    await db.batch((batch) {
      for (final category in PlacesCatalog.categories) {
        batch.insert(
          db.categories,
          CategoriesCompanion.insert(
            id: category.id,
            name: category.name,
            iconKey: category.iconKey,
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    });
  }
}
