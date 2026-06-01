# GET /v1/places

**Экраны прототипа**: `places-list.html`, `places-search.html`, `categories.html` (после «ПОКАЗАТЬ»)

**Назначение**: Получить список мест с опциональной фильтрацией по тексту и категориям.

## Запрос

```
GET /v1/places
```

### Query parameters

| Параметр | Тип | Обязательный | Описание |
|----------|-----|--------------|----------|
| `q` | string | нет | Текст поиска (поле «Поиск» в `places-search.html`) |
| `categoryIds` | string | нет | Список id категорий через запятую (`museum,park`) |

### Пример

```
GET /v1/places?q=муз&categoryIds=museum
```

## Ответ `200 OK`

```json
{
  "items": [
    {
      "id": "hermitage",
      "name": "Государственный Эрмитаж",
      "categoryId": "museum",
      "shortDescription": "Один из крупнейших и самых известных художественных музеев мира…",
      "fullDescription": "…",
      "address": "Дворцовая площадь, 2, Санкт-Петербург",
      "imageUrl": "https://example.com/hermitage.jpg"
    }
  ],
  "total": 1
}
```

> Поле `isFavorite` **не возвращается** API — вычисляется локально через таблицу `favorites`.

## Ошибки

| Код | Условие | Тело |
|-----|---------|------|
| 400 | Некорректный `categoryIds` | `{ "error": "invalid_category_ids" }` |
| 500 | Ошибка сервера | `{ "error": "internal_error" }` |

## Примечания реализации

- В v1 приложение может не вызывать endpoint (демо-seed в Drift).
- `PlacesRepository` при наличии сети: GET → upsert в `places` → UI читает из Drift.
