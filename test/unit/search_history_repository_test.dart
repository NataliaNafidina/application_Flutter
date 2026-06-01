import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/core/database/app_database.dart';
import 'package:nafidina_navigator/features/places/data/repositories/search_history_repository.dart';

void main() {
  late AppDatabase db;
  late SearchHistoryRepository repository;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = SearchHistoryRepository(db.historySearchDao);
  });

  tearDown(() async {
    await db.close();
  });

  group('SearchHistoryRepository', () {
    test('saveQuery добавляет запрос в историю', () async {
      await repository.saveQuery('Эрмитаж');

      final queries = await repository.watchQueries().first;
      expect(queries, contains('Эрмитаж'));
    });

    test('короткий запрос не сохраняется', () async {
      await repository.saveQuery('а');

      final queries = await repository.watchQueries().first;
      expect(queries, isEmpty);
    });

    test('clearHistory удаляет все записи', () async {
      await repository.saveQuery('Невский');
      await repository.clearHistory();

      final queries = await repository.watchQueries().first;
      expect(queries, isEmpty);
    });

    test('повторный запрос обновляет запись в истории', () async {
      await repository.saveQuery('первый запрос');
      await repository.saveQuery('второй запрос');
      await repository.saveQuery('первый запрос');

      final queries = await repository.watchQueries().first;
      expect(queries, contains('первый запрос'));
      expect(queries, contains('второй запрос'));
      expect(queries.length, 2);
    });
  });
}
