# Тесты: step-03-api-integration

## Автоматические

```bash
dart run build_runner build --delete-conflicting-outputs
flutter test test/unit/places_remote_data_source_test.dart
flutter test test/unit/places_repository_api_test.dart
```

- [ ] Unit: мок Dio (mocktail) — парсинг `GET /v1/places` JSON
- [ ] Unit: маппер DTO → Place
- [ ] Unit: repository вызывает remote при «online»

## Ручные тесты

- [ ] При включённой сети список загружается с API
- [ ] Поиск `?q=` возвращает отфильтрованный список
- [ ] Фильтр `categoryIds` сужает результаты
- [ ] Детали места по `GET /v1/places/{id}`
- [ ] При выключенной сети — fallback (mock или сообщение до step-04)
- [ ] Некорректный id — понятная ошибка на экране деталей
