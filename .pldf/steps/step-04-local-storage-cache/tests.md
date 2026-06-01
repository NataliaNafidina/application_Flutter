# Тесты: step-04-local-storage-cache

## Автоматические

```bash
dart run build_runner build --delete-conflicting-outputs
flutter test test/unit/places_dao_test.dart
flutter test test/unit/favorites_dao_test.dart
flutter test test/unit/places_repository_offline_test.dart
```

- [ ] Unit: DAO insert/search/filter (in-memory Drift database)
- [ ] Unit: repository отдаёт local при `isOnline == false`
- [ ] Unit: sync upsert после mock remote response
- [ ] Unit: favorites add/remove персистентны

## Ручные тесты

- [ ] Первый запуск без сети — seed-данные в списке
- [ ] Online: загрузка API → данные в списке → выключить сеть → те же данные видны
- [ ] Добавить в избранное → перезапуск приложения → место в избранном
- [ ] Тёмная тема сохраняется после перезапуска
- [ ] Онбординг не показывается повторно после завершения (prefs)
- [ ] Режим «самолёт» на эмуляторе — приложение usable
