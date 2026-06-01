# Прототип UI — «Интересные места»

## Запуск локального сервера

Из корня репозитория (или из этой папки):

### Python (рекомендуется)

```powershell
Set-Location m:\project\Nafidina\nafidina_navigator\.pldf\ui-prototype
python -m http.server 8000
```

Или запустите скрипт: `.\serve.ps1`

Откройте в браузере: [http://localhost:8000/index.html](http://localhost:8000/index.html)

### Node.js (альтернатива)

```powershell
cd m:\project\Nafidina\nafidina_navigator\.pldf\ui-prototype
npx --yes serve -p 8000
```

## Просмотр в Cursor

`Ctrl+Shift+P` → **Simple Browser: Show** → URL `http://localhost:8000/index.html`

## Структура

| Файл | Назначение |
|------|------------|
| `index.html` | Навигация по всем экранам |
| `onboarding*.html` | Онбординг (P2) |
| `places-list.html` | Главный каталог (P1) |
| `places-search.html` | Поиск, компактный список (P1) |
| `categories.html` | Фильтры (P1) |
| `place-details.html` | Детали места (P1) |
| `favorites.html` | Избранное (P1) |
| `settings.html` | Настройки, туториал (P1/P3) |
| `places-list-dark.html` | Тёмная тема (P1) |
| `shared.css` | Общие токены и стили |

Изображения в карточках загружаются с Unsplash (нужен интернет при просмотре).
