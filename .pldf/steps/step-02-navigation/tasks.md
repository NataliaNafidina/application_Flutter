# Задачи: step-02-navigation

## Зависимости pubspec

- [x] Добавить `go_router` в `pubspec.yaml`
- [x] Создать `lib/core/router/app_router.dart`

## Маршруты

- [x] `/` — redirect: если `!onboardingCompleted` → `/onboarding`, иначе `/places`
- [x] `/onboarding` — `OnboardingPage` (3 слайда, PageView)
- [x] `StatefulShellRoute` с ветками:
  - [x] `/places` — PlacesListPage
  - [x] `/favorites` — FavoritesPage
  - [x] `/settings` — SettingsPage
- [x] `/places/search` — PlacesSearchPage
- [x] `/places/categories` — CategoriesPage
- [x] `/places/:id` — PlaceDetailsPage

## UI навигации

- [x] `NavigationBar` / `BottomNavigationBar` — 3 вкладки по прототипу
- [x] AppBar «назад» на вложенных экранах
- [x] Deep link: `context.push('/places/$id')` с карточки списка

## Онбординг

- [x] Слайды по [onboarding.html](../../ui-prototype/onboarding.html) и 2, 3
- [x] Кнопки «Пропустить» / «Далее» / «Начать»
- [x] По завершении — `onboardingCompleted` в провайдере (пока in-memory; persist в step-04)
- [x] Settings: пункт «Смотреть туториал» → `context.go('/onboarding')` (P3)

## Интеграция main.dart

- [x] `MaterialApp.router` + `routerConfig: appRouter`
- [x] Удалить старые маршруты из legacy `main.dart` / `views`
