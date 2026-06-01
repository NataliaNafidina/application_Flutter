# Модель данных: Интересные места

**Основано на**: [.pldf/ui-design.md](ui-design.md), [.pldf/ui-prototype/](ui-prototype/), [.pldf/tech-stack.md](tech-stack.md)

**Дата**: 2026-06-01

## Обзор

Данные приложения разделены на три слоя хранения:

| Слой | Технология | Сущности |
|------|------------|----------|
| Ключ-значение | SharedPreferences | настройки пользователя на устройстве |
| Реляционное локальное | Drift (SQLite) | места, категории, избранное |
| Удалённый (перспектива) | REST API + Dio | каталог мест и справочник категорий |

Избранное и настройки **не синхронизируются** с сервером (без регистрации, данные на устройстве — см. [concept.md](concept.md)).

## Доменные сущности

### Place (Место)

Соответствует карточкам в `places-list.html`, строкам в `places-search.html`, экрану `place-details.html`.

| Поле | Тип | Обязательное | Описание | UI |
|------|-----|--------------|----------|-----|
| `id` | `String` | да | Уникальный идентификатор | — |
| `name` | `String` | да | Название | card-title, detail-title |
| `categoryId` | `String` | да | FK на Category | card-badge, detail-cat |
| `shortDescription` | `String` | да | Краткое описание (до 2 строк) | card-desc |
| `fullDescription` | `String` | да | Полное описание | detail-desc |
| `address` | `String` | да | Адрес | detail-address |
| `imageUrl` | `String?` | нет | URL изображения | card-image, hero |
| `isFavorite` | `bool` | — | Вычисляемое: есть запись в `favorites` | ♥, «В Избранном» |

**Валидация**:
- `name`: 1–200 символов, не пустое
- `shortDescription`: 1–500 символов
- `fullDescription`: 1–5000 символов
- `address`: 1–300 символов
- `imageUrl`: валидный URL или `null`

> Поле `rating` из текущего кода `lib/models/place.dart` **не используется** в прототипах и не входит в целевую модель.

### Category (Категория)

Справочник для экрана `categories.html` (сетка 3×3).

| Поле | Тип | Обязательное | Описание | UI |
|------|-----|--------------|----------|-----|
| `id` | `String` | да | Стабильный slug | фильтр API |
| `name` | `String` | да | Отображаемое имя | cat-name |
| `iconKey` | `String` | да | Ключ иконки в приложении | cat-circle |

**Фиксированный набор категорий** (из прототипа):

| id | name |
|----|------|
| `temple` | Храм |
| `monument` | Памятник |
| `park` | Парк |
| `theater` | Театр |
| `museum` | Музей |
| `hotel` | Отель |
| `restaurant` | Ресторан |
| `cafe` | Кафе |
| `special` | Особое место |

### Favorite (Избранное)

Связь пользователя (устройства) с местом. Только локально.

| Поле | Тип | Обязательное | Описание |
|------|-----|--------------|----------|
| `placeId` | `String` | да | PK/FK → `places.id` |
| `addedAt` | `DateTime` | да | Время добавления (для сортировки) |

**Правила**:
- Одно место — не более одной записи в избранном
- Удаление: по `placeId` (кнопка × в `favorites.html`, повторный тап ♥)

### UserPreferences (Настройки)

Только SharedPreferences, не таблица Drift.

| Ключ | Тип | По умолчанию | UI |
|------|-----|--------------|-----|
| `isDarkTheme` | `bool` | `false` | переключатель в `settings.html` |
| `onboardingCompleted` | `bool` | `false` | первый запуск → `onboarding.html` |

Контент онбординга (тексты слайдов) — **статические ресурсы** в `features/onboarding/`, не персистентные данные.

## Схема базы данных (Drift)

```sql
-- Справочник категорий (seed при первом запуске)
CREATE TABLE categories (
  id TEXT PRIMARY KEY NOT NULL,
  name TEXT NOT NULL,
  icon_key TEXT NOT NULL
);

-- Каталог мест (seed и/или синхронизация с API)
CREATE TABLE places (
  id TEXT PRIMARY KEY NOT NULL,
  name TEXT NOT NULL,
  category_id TEXT NOT NULL REFERENCES categories(id),
  short_description TEXT NOT NULL,
  full_description TEXT NOT NULL,
  address TEXT NOT NULL,
  image_url TEXT,
  updated_at INTEGER NOT NULL  -- Unix ms, для инвалидации кэша
);

-- Избранное (только на устройстве)
CREATE TABLE favorites (
  place_id TEXT PRIMARY KEY NOT NULL REFERENCES places(id) ON DELETE CASCADE,
  added_at INTEGER NOT NULL
);

CREATE INDEX idx_places_category ON places(category_id);
CREATE INDEX idx_places_name ON places(name);
```

### ER-диаграмма

```mermaid
erDiagram
    categories ||--o{ places : "category_id"
    places ||--o| favorites : "place_id"

    categories {
        text id PK
        text name
        text icon_key
    }
    places {
        text id PK
        text name
        text category_id FK
        text short_description
        text full_description
        text address
        text image_url
        int updated_at
    }
    favorites {
        text place_id PK_FK
        int added_at
    }
```

## Состояния UI и данные

| Состояние UI | Условие | Источник данных |
|--------------|---------|-----------------|
| Список мест (карточки) | без фильтров | `PlacesDao.watchAll()` |
| Список отфильтрован | выбраны категории | `PlacesDao.watchByCategoryIds(ids)` |
| Поиск (компактный список) | `q` не пустой | `PlacesDao.searchByName(q)` |
| Пустой поиск | 0 результатов | UI-сообщение (ui-design) |
| Избранное не пусто | `favorites` ≥ 1 | join `places` + `favorites` |
| Избранное пусто | `favorites` = 0 | `favorites-empty.html` |
| Место в избранном | запись в `favorites` | `isFavorite = true` |
| Тёмная тема | `isDarkTheme = true` | `ThemeMode.dark` |

## DTO (сетевой слой)

Для ответов внешнего API (json_serializable):

```dart
// PlaceDto — ответ API (без isFavorite)
{
  "id": "string",
  "name": "string",
  "categoryId": "string",
  "shortDescription": "string",
  "fullDescription": "string",
  "address": "string",
  "imageUrl": "string | null"
}

// CategoryDto
{
  "id": "string",
  "name": "string",
  "iconKey": "string"
}
```

Маппинг `PlaceDto` → таблица `places` выполняется в `PlacesLocalDataSource` при синхронизации.

## Фильтрация и поиск (бизнес-логика)

Параметры из прототипов:

| Экран | Параметр | Логика |
|-------|----------|--------|
| `categories.html` | выбранные `categoryIds[]` | AND: место.categoryId ∈ выбранные |
| `categories.html` | «Очистить» | сброс выбора → все категории |
| `categories.html` | «ПОКАЗАТЬ (N)» | N = количество выбранных категорий |
| `places-search.html` | `q` | `name` ILIKE `%q%` (регистронезависимо) |

Комбинация поиска и категорий: если активны оба — применяются **оба** условия (пересечение).

## Миграции

- **v1**: таблицы `categories`, `places`, `favorites` + seed категорий (9 шт.) + seed мест (демо)
- **v2+**: при подключении API — поле `synced_at` в метаданных БД (опционально, не в v1)

## Связь экранов прототипа с моделью

| Прототип | Сущности / операции |
|----------|---------------------|
| `places-list.html` | `Place[]`, toggle favorite |
| `places-search.html` | `Place[]` (compact), search `q` |
| `categories.html` | `Category[]`, filter state |
| `place-details.html` | `Place` (full), toggle favorite |
| `favorites.html` | `Place[]` via favorites, remove |
| `favorites-empty.html` | пустой список favorites |
| `settings.html` | `UserPreferences` |
| `onboarding*.html` | `onboardingCompleted` |
| `places-list-dark.html` | те же данные, только тема |

---

Версия: 1.0 | Дата: 2026-06-01
