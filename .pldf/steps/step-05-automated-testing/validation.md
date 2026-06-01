# Критерии валидации: step-05-automated-testing

## Функциональные требования

- [ ] Критические сценарии P1 покрыты integration_test
- [ ] Регрессия P2/P3 (онбординг) есть в автотестах

## Технические требования

- [ ] Тесты изолированы: mocktail для Dio/DAO, overrides для Riverpod
- [ ] Нет зависимости integration-тестов от production API (моки/seed)

## Тестирование

- [ ] `flutter test` — 0 failures
- [ ] `flutter test integration_test` — 0 failures на Android emulator
- [ ] README содержит инструкции запуска

## Завершение проекта

- [ ] Все 5 этапов реализации пройдены
- [ ] implementation-plan.md выполнен

**Следующий шаг**: `/pldf.review` или `/pldf.security` (по желанию)

**Статус**: Не начат
