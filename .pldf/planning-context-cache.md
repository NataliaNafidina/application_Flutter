# Кэш контекста планирования

**Дата создания**: 2026-06-01  
**Дата последнего обновления**: 2026-06-01

## Краткое резюме архитектуры

Flutter-приложение «Интересные места» (Android), структура **feature-first**: `places`, `favorites`, `settings`, `onboarding` + `core/` (БД, сеть, роутинг, тема, DI). UI читает данные только через **Riverpod** → **Repository** → DataSource (Dio / Drift / SharedPreferences). Существующий код в `lib/views`, `lib/viewmodels` мигрируется в `lib/features/*/presentation`.

## Ключевые технические решения

- **Riverpod** вместо legacy Provider/ViewModels для UI-состояния.
- **go_router** + `StatefulShellRoute` — три вкладки (Список, Избранное, Настройки).
- **REST API** (Dio) — только каталог: 3 эндпоинта в OpenAPI.
- **Drift** — места, категории, избранное; **SharedPreferences** — тема и онбординг.
- **Offline-first**: UI подписан на Drift; при сети — синхронизация с API.

## Структура данных

- **Place**, **Category** — каталог (Drift + опционально API).
- **Favorite** — связь `place_id` (только локально).
- **UserPreferences** — `isDarkTheme`, `onboardingCompleted` (prefs).

## Паттерны и подходы

Repository, DAO, Remote/Local DataSource, MVVM-подобный слой через Riverpod, get_it для DI.

## Основные зависимости между компонентами

```
Этап 1 (экраны+state) → Этап 2 (навигация) → Этап 3 (API) → Этап 4 (кэш/офлайн) → Этап 5 (тесты)
```

Presentation зависит от domain/repositories; repositories не зависят от UI.
