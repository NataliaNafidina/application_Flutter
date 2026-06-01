# Задачи: step-02-navigation

## Зависимости pubspec

- [ ] Добавить `go_router` в `pubspec.yaml`
- [ ] Создать `lib/core/router/app_router.dart`

## Маршруты

- [ ] `/` — redirect: если `!onboardingCompleted` → `/onboarding`, иначе `/places`
- [ ] `/onboarding` — `OnboardingPage` (3 слайда, PageView)
- [ ] `StatefulShellRoute` с ветками:
  - [ ] `/places` — PlacesListPage
  - [ ] `/favorites` — FavoritesPage
  - [ ] `/settings` — SettingsPage
- [ ] `/places/search` — PlacesSearchPage
- [ ] `/places/categories` — CategoriesPage
- [ ] `/places/:id` — PlaceDetailsPage

## UI навигации

- [ ] `NavigationBar` / `BottomNavigationBar` — 3 вкладки по прототипу
- [ ] AppBar «назад» на вложенных экранах
- [ ] Deep link: `context.push('/places/$id')` с карточки списка

## Онбординг

- [ ] Слайды по [onboarding.html](../../ui-prototype/onboarding.html) и 2, 3
- [ ] Кнопки «Пропустить» / «Далее» / «Начать»
- [ ] По завершении — `onboardingCompleted` в провайдере (пока in-memory; persist в step-04)
- [ ] Settings: пункт «Смотреть туториал» → `context.go('/onboarding')` (P3)

## Интеграция main.dart

- [ ] `MaterialApp.router` + `routerConfig: appRouter`
- [ ] Удалить старые маршруты из legacy `main.dart` / `views`
