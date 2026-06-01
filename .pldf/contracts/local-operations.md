# Локальные операции данных (без REST)

Операции из прототипов, которые **не имеют** внешних HTTP-эндпоинтов (данные на устройстве).

## Избранное

| Действие в прототипе | Слой | Операция |
|---------------------|------|----------|
| ♥ на карточке (`places-list.html`) | `FavoritesDao` | `insertFavorite(placeId)` / `deleteFavorite(placeId)` |
| «В Избранном» (`place-details.html`) | `FavoritesDao` | toggle |
| × на карточке (`favorites.html`) | `FavoritesDao` | `deleteFavorite(placeId)` |
| Список избранного | `FavoritesDao` | `watchFavoritePlaces()` → join с `places` |
| Пустое состояние | `FavoritesDao` | count = 0 |

## Настройки

| Действие в прототипе | Слой | Ключ / операция |
|---------------------|------|-----------------|
| Переключатель «Тёмная тема» | `SettingsLocalDataSource` | `isDarkTheme` |
| Завершение онбординга («Начать», «Пропустить») | `SettingsLocalDataSource` | `onboardingCompleted = true` |
| «Смотреть туториал» (P3) | Навигация | сброс не требуется; только переход на onboarding |

## Онбординг

Слайды `onboarding.html` … `onboarding-3.html` — статический контент в коде, без персистентных полей кроме `onboardingCompleted`.

---

См. также: [data-model.md](../data-model.md)
