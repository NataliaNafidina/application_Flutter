# Шаг 04: Локальное хранилище и офлайн-кэш

**Номер**: step-04-local-storage-cache  
**Дата создания**: 2026-06-01  
**Зависимости**: step-03-api-integration

## Описание

Реализовать **offline-first** слой данных: **Drift** (SQLite) для мест, категорий и избранного; **SharedPreferences** для темы и флага онбординга; **connectivity_plus** для определения сети. При отсутствии API приложение показывает **последний кэш** из БД и seed при первом запуске.

**Почему важен**: сценарий «смартфон без доступа к API» из запроса студента; избранное и настройки работают только локально.

## Связанные артефакты

- [.pldf/data-model.md](../../data-model.md) — таблицы places, categories, favorites
- [.pldf/contracts/local-operations.md](../../contracts/local-operations.md)
- [.pldf/architecture.md](../../architecture.md) — offline-first, DAO

## Покрываемые функции

| Приоритет | Функция |
|-----------|---------|
| P1 | Избранное (персистентное) |
| P1 | Тёмная тема (сохранение в prefs) |
| P1 | Каталог без сети (кэш + seed) |
| P2 | Онбординг — флаг `onboardingCompleted` в prefs |
