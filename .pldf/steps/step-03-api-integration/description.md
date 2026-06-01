# Шаг 03: Работа с API

**Номер**: step-03-api-integration  
**Дата создания**: 2026-06-01  
**Зависимости**: step-02-navigation

## Описание

Подключить **Dio** и **remote data source** для каталога мест по контрактам OpenAPI. Реализовать DTO, мапперы в domain entities, обновить `PlacesRepository` для загрузки с сервера при наличии сети. На этом этапе допустимо **временное** хранение ответа в памяти; полный офлайн-кэш — step-04.

**Почему важен**: переход от демо-данных к актуальному каталогу; проверка контрактов API на реальном или mock-сервере.

## Связанные артефакты

- [.pldf/contracts/openapi.yaml](../../contracts/openapi.yaml)
- [.pldf/contracts/get-places.md](../../contracts/get-places.md)
- [.pldf/contracts/get-place-by-id.md](../../contracts/get-place-by-id.md)
- [.pldf/contracts/get-categories.md](../../contracts/get-categories.md)

## Покрываемые функции

| Приоритет | Функция |
|-----------|---------|
| P1 | Список, поиск, фильтры, детали — данные с API |

**Не в scope**: избранное, настройки, онбординг — [local-operations.md](../../contracts/local-operations.md)
