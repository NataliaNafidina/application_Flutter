import '../../../../core/database/daos/history_search_dao.dart';

/// Репозиторий истории поиска (обёртка над [HistorySearchDao]).
class SearchHistoryRepository {
  SearchHistoryRepository(this._dao);

  final HistorySearchDao _dao;

  Future<void> saveQuery(String query) => _dao.addQuery(query);

  Stream<List<String>> watchQueries({int limit = 10}) =>
      _dao.watchRecentQueries(limit: limit);

  Future<void> clearHistory() => _dao.clearAll();
}
