import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/database_providers.dart';

final searchHistoryProvider = StreamProvider<List<String>>((ref) {
  return ref.watch(historySearchDaoProvider).watchRecentQueries();
});

final searchHistoryActionsProvider = Provider<SearchHistoryActions>((ref) {
  return SearchHistoryActions(ref);
});

class SearchHistoryActions {
  SearchHistoryActions(this._ref);

  final Ref _ref;

  Future<void> clearAll() =>
      _ref.read(historySearchDaoProvider).clearAll();

  Future<void> applyQuery(String query) =>
      _ref.read(historySearchDaoProvider).addQuery(query);
}
