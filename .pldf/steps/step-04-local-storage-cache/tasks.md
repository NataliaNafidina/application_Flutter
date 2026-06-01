# Задачи: step-04-local-storage-cache

## Drift

- [ ] `drift`, `sqlite3_flutter_libs`, `path_provider`, `drift_dev` в pubspec
- [ ] `lib/core/database/app_database.dart` — таблицы Places, Categories, Favorites
- [ ] `places_dao.dart`, `favorites_dao.dart` — watch*, search, filter by categoryIds
- [ ] `database_seed.dart` — 9 категорий + демо-места (первый запуск)
- [ ] `dart run build_runner build` для кодогенерации

## Data sources и repositories

- [ ] `places_local_data_source.dart` — DAO
- [ ] `PlacesRepositoryImpl` offline-first:
  - [ ] UI читает `Stream` из Drift
  - [ ] При online — sync: remote → upsert в places
  - [ ] При offline/ошибке API — только local
- [ ] `FavoritesRepository` + `FavoritesDao` — add/remove/list
- [ ] `SettingsRepository` + `settings_local_data_source` — SharedPreferences

## Connectivity

- [ ] `connectivity_plus` — провайдер `isOnlineProvider`
- [ ] Баннер «Нет сети. Показаны сохранённые данные» (опционально)

## Миграция с mock

- [ ] Удалить `places_repository_mock.dart` из production path
- [ ] Перенести `PreferencesService` в settings feature
- [ ] `isFavorite` вычислять join с favorites

## Синхронизация

- [ ] Стратегия: full refresh каталога при успешном GET /v1/places
- [ ] Детали: при online — GET by id и upsert; offline — read from Drift
- [ ] Не блокировать UI настройками при отсутствии сети
