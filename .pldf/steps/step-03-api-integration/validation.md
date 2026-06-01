# Критерии валидации: step-03-api-integration

## Функциональные требования

- [ ] Реализованы 3 REST-эндпоинта из openapi.yaml
- [ ] Список, поиск, фильтры и детали получают данные с API при online

## Технические требования

- [ ] UI не импортирует Dio — только Repository
- [ ] DTO соответствуют схемам OpenAPI
- [ ] HTTPS для production baseUrl (если задан)

## Тестирование

- [ ] Unit-тесты remote source и repository с мок Dio проходят
- [ ] Ручная проверка с реальным или mock API

## Контракты

- [ ] Запросы/ответы соответствуют get-places.md, get-place-by-id.md, get-categories.md

## Готовность к следующему шагу

- [ ] Ответы API готовы к сохранению в Drift (step-04)

**Следующий шаг**: step-04-local-storage-cache

**Статус**: Не начат
