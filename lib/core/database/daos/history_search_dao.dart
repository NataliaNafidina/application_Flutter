import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'history_search_dao.g.dart';

@DriftAccessor(tables: [SearchHistoryEntries])
class HistorySearchDao extends DatabaseAccessor<AppDatabase>
    with _$HistorySearchDaoMixin {
  HistorySearchDao(super.db);

  static const _maxEntries = 20;

  Stream<List<String>> watchRecentQueries({int limit = 10}) {
    final q = select(searchHistoryEntries)
      ..orderBy([(t) => OrderingTerm.desc(t.searchedAt)])
      ..limit(limit);
    return q.watch().map((rows) => rows.map((r) => r.query).toList());
  }

  Future<void> addQuery(String rawQuery) async {
    final query = rawQuery.trim();
    if (query.length < 2) return;

    await into(searchHistoryEntries).insert(
      SearchHistoryEntriesCompanion.insert(
        query: query,
        searchedAt: DateTime.now().millisecondsSinceEpoch,
      ),
      mode: InsertMode.insertOrReplace,
    );

    final all = await (select(searchHistoryEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.searchedAt)]))
        .get();
    if (all.length > _maxEntries) {
      final toRemove = all.skip(_maxEntries).map((e) => e.query).toList();
      for (final old in toRemove) {
        await (delete(searchHistoryEntries)..where((t) => t.query.equals(old)))
            .go();
      }
    }
  }

  Future<void> clearAll() async {
    await delete(searchHistoryEntries).go();
  }
}
