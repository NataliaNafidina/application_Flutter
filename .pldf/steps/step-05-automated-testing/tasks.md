# Задачи: step-05-automated-testing

## Инфраструктура тестов

- [ ] `mocktail`, `integration_test` в pubspec (dev)
- [ ] Структура: `test/unit/`, `test/widget/`, `integration_test/`
- [ ] `test/helpers/` — pumpApp с ProviderScope, mock repositories
- [ ] CI-скрипт (опционально): `flutter test` + `flutter test integration_test`

## Unit-тесты

- [ ] `places_repository_impl_test.dart` — online/offline/sync
- [ ] `favorites_repository_test.dart`
- [ ] `settings_repository_test.dart`
- [ ] `place_dto_mapper_test.dart`
- [ ] `places_dao_test.dart`, `favorites_dao_test.dart`

## Widget-тесты

- [ ] `place_card_test.dart`
- [ ] `places_list_page_test.dart` — список с mock provider
- [ ] `settings_page_test.dart` — переключение ThemeMode
- [ ] `favorites_empty_test.dart` — empty state

## Integration-тесты

- [ ] `app_test.dart` или `catalog_flow_test.dart`:
  - [ ] Список → детали → назад
  - [ ] Добавить в избранное → вкладка Избранное
- [ ] `offline_flow_test.dart` (с override isOnline=false):
  - [ ] Список не пуст при seed
- [ ] `onboarding_flow_test.dart` (P2):
  - [ ] Первый запуск → онбординг → список

## Качество

- [ ] Минимальный порог: все тесты в `test/` зелёные
- [ ] Документировать в README команды запуска
