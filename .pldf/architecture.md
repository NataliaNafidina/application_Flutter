# Архитектура проекта: Интересные места

**Основано на**: [.pldf/concept.md](concept.md), [.pldf/ui-design.md](ui-design.md), [.pldf/tech-stack.md](tech-stack.md)

**Дата**: 2026-06-01

## Структура проекта

Целевая структура соответствует **feature-first** из tech-stack. Существующий код в `lib/views`, `lib/viewmodels` мигрируется поэтапно в `lib/features/*/presentation`.

```
nafidina_navigator/
├── lib/
│   ├── main.dart                    # точка входа, ProviderScope, MaterialApp.router
│   ├── core/
│   │   ├── database/
│   │   │   ├── app_database.dart    # Drift: tables, DAO accessors
│   │   │   ├── daos/
│   │   │   │   ├── places_dao.dart
│   │   │   │   └── favorites_dao.dart
│   │   │   └── seed/
│   │   │       └── database_seed.dart   # 9 категорий + демо-места
│   │   ├── network/
│   │   │   ├── dio_client.dart
│   │   │   ├── api_constants.dart
│   │   │   └── interceptors/
│   │   ├── router/
│   │   │   └── app_router.dart      # go_router: вкладки + стеки
│   │   ├── theme/
│   │   │   ├── app_theme.dart       # светлая/тёмная (ui-design tokens)
│   │   │   └── app_colors.dart
│   │   └── di/
│   │       └── injection.dart       # get_it: Dio, DB, repositories
│   └── features/
│       ├── places/
│       │   ├── data/
│       │   │   ├── models/          # PlaceDto, mappers
│       │   │   ├── datasources/
│       │   │   │   ├── places_remote_data_source.dart
│       │   │   │   └── places_local_data_source.dart
│       │   │   └── repositories/
│       │   │       └── places_repository_impl.dart
│       │   ├── domain/
│       │   │   ├── entities/        # Place, Category
│       │   │   └── repositories/    # abstract PlacesRepository
│       │   └── presentation/
│       │       ├── providers/       # Riverpod
│       │       ├── pages/
│       │       │   ├── places_list_page.dart      # places-list.html
│       │       │   ├── places_search_page.dart    # places-search.html
│       │       │   ├── categories_page.dart       # categories.html
│       │       │   └── place_details_page.dart    # place-details.html
│       │       └── widgets/
│       │           ├── place_card.dart
│       │           └── place_compact_tile.dart
│       ├── favorites/
│       │   ├── data/ …
│       │   ├── domain/ …
│       │   └── presentation/
│       │       ├── pages/
│       │       │   └── favorites_page.dart        # favorites / favorites-empty
│       │       └── providers/
│       ├── settings/
│       │   ├── data/
│       │   │   ├── datasources/settings_local_data_source.dart
│       │   │   └── repositories/settings_repository_impl.dart
│       │   ├── domain/
│       │   └── presentation/
│       │       └── pages/settings_page.dart       # settings.html
│       └── onboarding/
│           ├── presentation/
│           │   ├── pages/onboarding_page.dart     # onboarding 1–3
│           │   └── widgets/onboarding_slide.dart
│           └── content/           # статические тексты слайдов
├── test/
│   ├── unit/                      # репозитории, DAO (mocktail)
│   └── integration/               # список → детали → избранное
├── integration_test/
├── assets/
│   └── images/                    # плейсхолдеры при ошибке imageUrl
└── .pldf/                         # артефакты PLDF
```

**Обоснование**: модули `places`, `favorites`, `settings`, `onboarding` совпадают с экранами прототипа и нижней навигацией; `core/` содержит переиспользуемую инфраструктуру (БД, сеть, роутинг, DI).

### Навигация (go_router)

```
/                          → redirect: onboarding или /places
/onboarding                → OnboardingPage (3 слайда)
/places                    → PlacesListPage (вкладка «Список»)
/places/search             → PlacesSearchPage
/places/categories         → CategoriesPage
/places/:id                → PlaceDetailsPage
/favorites                 → FavoritesPage (вкладка «Избранное»)
/settings                  → SettingsPage (вкладка «Настройки»)
```

`StatefulShellRoute` — три вкладки нижней панели (`places-list.html`, `favorites.html`, `settings.html`).

## Модель данных

**Ссылка на детальную модель**: [data-model.md](data-model.md)

**Краткое описание**:
- **Place** — каталог мест (краткое и полное описание, адрес, категория, изображение)
- **Category** — 9 фиксированных категорий из прототипа
- **Favorite** — связь place_id ↔ устройство (только Drift)
- **UserPreferences** — `isDarkTheme`, `onboardingCompleted` (SharedPreferences)

**Связи**: `categories` 1—* `places`; `places` 0—1 `favorites`.

## API контракты

**Ссылка на контракты**: [contracts/](contracts/)

**OpenAPI**: [contracts/openapi.yaml](contracts/openapi.yaml)

**Краткое описание**:
- **Количество REST-эндпоинтов**: 3 (только внешний каталог)
- **Группы**:
  - `GET /v1/places` — список, поиск, фильтр по категориям
  - `GET /v1/places/{placeId}` — детали места
  - `GET /v1/categories` — справочник категорий

**Локальные операции** (без REST): избранное, настройки, онбординг — [contracts/local-operations.md](contracts/local-operations.md).

### Соответствие экранов прототипа и источников данных

| Прототип | REST API | Локально |
|----------|----------|----------|
| `places-list.html` | `GET /v1/places` (опц.) | Drift + favorites join |
| `places-search.html` | `GET /v1/places?q=` | Drift search |
| `categories.html` | `GET /v1/categories` (опц.) | Drift seed + UI state |
| `place-details.html` | `GET /v1/places/{id}` | Drift + favorite toggle |
| `favorites.html` | — | FavoritesDao |
| `favorites-empty.html` | — | пустой favorites |
| `settings.html` | — | SharedPreferences |
| `onboarding*.html` | — | статика + prefs |
| `places-list-dark.html` | — | ThemeMode (prefs) |

## Внешние зависимости

### Внешние сервисы/API

| Сервис | Назначение | Статус v1 |
|--------|------------|-----------|
| Catalog REST API | Каталог мест и категорий | Опционально; демо-seed в Drift |
| Unsplash / CDN (прототип) | URL изображений в демо-данных | Только в seed/mock |

Отдельный backend **не разрабатывается** на этапе v1.

### Библиотеки и пакеты

См. [tech-stack.md](tech-stack.md). К добавлению на реализации:

| Пакет | Версия (ориентир) | Назначение |
|-------|-------------------|------------|
| dio | ^5.x | HTTP |
| drift, sqlite3_flutter_libs, path_provider | актуальные stable | SQLite |
| flutter_riverpod | ^2.x | UI state |
| go_router | ^14.x | навигация |
| get_it | ^8.x | DI |
| shared_preferences | ^2.5.x | уже в pubspec |
| connectivity_plus | ^6.x | online/offline |
| json_annotation / json_serializable | ^4.x | DTO |
| mocktail | dev | тесты |

### Инструменты разработки

- **Flutter SDK** — сборка Android APK
- **build_runner** — Drift + json_serializable
- **Android Studio / VS Code** — разработка
- **flutter_lints** — анализ кода

## Принципы организации кода

- **Feature-first**: экран и бизнес-логика фичи живут в одном модуле
- **Разделение слоёв**: `presentation` → `domain` (абстракции) → `data` (DAO, Dio, prefs)
- **Единая точка данных для UI**: виджеты не вызывают Dio/Drift напрямую — только через Riverpod + Repository
- **Offline-first**: чтение из Drift; синхронизация с API при наличии сети
- **Прототип как источник истины**: нет полей и эндпоинтов, которых нет в HTML-макетах
- **DRY**: общие `PlaceCard`, `PlaceCompactTile`, тема в `core/theme`

## Архитектурные паттерны

| Паттерн | Применение |
|---------|------------|
| **Repository** | `PlacesRepository`, `FavoritesRepository`, `SettingsRepository` |
| **DAO** | `PlacesDao`, `FavoritesDao` (Drift) |
| **Data Source** | Remote (Dio), Local (Drift), Prefs |
| **MVVM-подобный** | Riverpod providers вместо legacy ViewModels |
| **Dependency Injection** | get_it при старте; Riverpod overrides в тестах |

### Поток данных (каталог мест)

```mermaid
flowchart LR
    UI[Presentation\nRiverpod] --> Repo[PlacesRepository]
    Repo --> Local[PlacesLocalDataSource\nDrift DAO]
    Repo --> Remote[PlacesRemoteDataSource\nDio]
    Remote --> API[(REST /v1/places)]
    Local --> DB[(SQLite)]
```

### Поток избранного (только локально)

```mermaid
flowchart LR
    UI[FavoritesPage] --> FavRepo[FavoritesRepository]
    FavRepo --> FavDao[FavoritesDao]
    FavDao --> DB[(SQLite)]
```

## Безопасность

- **Аутентификация**: не требуется (нет аккаунтов)
- **Авторизация**: N/A
- **Защита данных**: избранное и настройки только на устройстве; при подключении API — HTTPS, валидация JSON-схемы DTO

## Производительность

- **Кэширование**: полный каталог в `places`; UI всегда читает Drift (`watch*` streams)
- **Списки**: `ListView.builder` / slivers; изображения с кэшем сети (при реализации — `cached_network_image` по желанию)
- **Поиск**: debounce 300 ms на вводе в `places-search`
- **Фильтры**: запрос к DAO при изменении выбранных категорий, без лишних сетевых вызовов в v1

## Валидация архитектуры

| Критерий | Статус |
|----------|--------|
| Все экраны прототипов покрыты данными (REST или локально) | ✓ |
| Модель данных покрывает все поля UI | ✓ |
| Структура соответствует Flutter + feature-first | ✓ |
| Контракты соответствуют формам/действиям прототипов | ✓ |
| Нет лишних REST-эндпоинтов (favorites/settings/onboarding) | ✓ |
| Модель нормализована (categories, places, favorites) | ✓ |
| Расширяемость (API, новые фичи в `features/`) | ✓ |
| Документация создана | ✓ |

---

## Ключевые решения этапа

### 1. Feature-first + Repository/DAO вместо монолитных ViewModels

- **Причина**: tech-stack зафиксировал Drift, Dio, Riverpod и разделение по экранам; текущая структура `lib/viewmodels` не масштабируется под избранное, настройки и будущий API.
- **Влияние**: implementation-plan — миграция по фичам: `core/database` → репозитории → экраны; тесты на уровне Repository/DAO.

### 2. REST API только для каталога; избранное и настройки — локально

- **Причина**: концепция — без регистрации, данные на устройстве; в прототипах нет серверных форм для избранного и темы.
- **Влияние**: 3 эндпоинта в OpenAPI; `FavoritesRepository` и `SettingsRepository` без Dio; plan не включает разработку backend.

### 3. Offline-first: Drift как источник истины для UI

- **Причина**: демо-данные на старте и работа без сети; Dio — опциональная синхронизация.
- **Влияние**: экраны подписываются на `Stream` из DAO; первый шаг реализации — seed + Drift, затем подключение remote data source.

---

**Примечание**: Записываются только самые критичные решения этапа проектирования архитектуры.

---

**Статус**: Черновик  
**Утверждено**: —
