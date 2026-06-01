import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final placesDaoProvider = Provider((ref) => ref.watch(appDatabaseProvider).placesDao);

final favoritesDaoProvider =
    Provider((ref) => ref.watch(appDatabaseProvider).favoritesDao);

final historySearchDaoProvider =
    Provider((ref) => ref.watch(appDatabaseProvider).historySearchDao);
