# GET /v1/categories

**Экран прототипа**: `categories.html`

**Назначение**: Получить справочник категорий для сетки фильтров.

## Запрос

```
GET /v1/categories
```

Без параметров.

## Ответ `200 OK`

```json
{
  "items": [
    { "id": "temple", "name": "Храм", "iconKey": "temple" },
    { "id": "monument", "name": "Памятник", "iconKey": "monument" },
    { "id": "park", "name": "Парк", "iconKey": "park" },
    { "id": "theater", "name": "Театр", "iconKey": "theater" },
    { "id": "museum", "name": "Музей", "iconKey": "museum" },
    { "id": "hotel", "name": "Отель", "iconKey": "hotel" },
    { "id": "restaurant", "name": "Ресторан", "iconKey": "restaurant" },
    { "id": "cafe", "name": "Кафе", "iconKey": "cafe" },
    { "id": "special", "name": "Особое место", "iconKey": "special" }
  ]
}
```

## Ошибки

| Код | Условие | Тело |
|-----|---------|------|
| 500 | Ошибка сервера | `{ "error": "internal_error" }` |

## Примечания реализации

- В v1 категории могут поставляться seed-скриптом в Drift без сетевого запроса.
- Выбор категорий и счётчик «ПОКАЗАТЬ (N)» — состояние UI (Riverpod), не API.
