# Задачи: step-01-screens-and-state

## Подготовка проекта

- [x] Добавить в `pubspec.yaml`: `flutter_riverpod`, `flutter_lints` (если ещё не подключён анализ)
- [x] Обернуть приложение в `ProviderScope` в `lib/main.dart`
- [x] Создать `lib/core/theme/app_theme.dart`, `app_colors.dart` по токенам из ui-design (#2E3152, #81C784)

## Структура features

- [x] Создать `lib/features/places/domain/entities/` — Place, Category
- [x] Создать `lib/features/places/domain/repositories/places_repository.dart` (abstract)
- [x] Создать `lib/features/places/data/repositories/places_repository_mock.dart` — статический список ~10–15 мест, 9 категорий
- [x] Аналогично `favorites`, `settings` — mock-репозитории

## Экраны places (прототипы)

- [x] `places_list_page.dart` — [.pldf/ui-prototype/places-list.html](../../ui-prototype/places-list.html)
- [x] `places_search_page.dart` — [places-search.html](../../ui-prototype/places-search.html)
- [x] `categories_page.dart` — [categories.html](../../ui-prototype/categories.html)
- [x] `place_details_page.dart` — [place-details.html](../../ui-prototype/place-details.html)
- [x] Виджеты: `place_card.dart`, `place_compact_tile.dart`, `empty_state.dart`

## Экраны favorites и settings

- [x] `favorites_page.dart` — [favorites.html](../../ui-prototype/favorites.html), [favorites-empty.html](../../ui-prototype/favorites-empty.html)
- [x] `settings_page.dart` — [settings.html](../../ui-prototype/settings.html), переключатель тёмной темы

## Riverpod-провайдеры

- [x] `placesListProvider` — список мест, фильтр по категориям
- [x] `searchQueryProvider` + debounce 300 ms для поиска
- [x] `selectedCategoriesProvider` — мультивыбор категорий
- [x] `placeDetailsProvider(id)` — детали места
- [x] `favoritesProvider` — Set/id списка избранного (in-memory)
- [x] `themeModeProvider` — светлая/тёмная тема

## Рефакторинг legacy

- [x] Постепенно удалить или заменить `lib/viewmodels/*`, `lib/views/*` после переноса логики в features
- [x] Убрать `rating` из модели Place (не в data-model)
