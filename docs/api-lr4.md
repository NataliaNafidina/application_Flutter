# ЛР4: локальный бекенд + приложение

Приложение **nafidina_navigator** рассчитано на тот же API, что и учебный репозиторий **flutter_course_backend** (Surf).

## 1. Клонировать и поднять бекенд

```bash
git clone https://github.com/surfstudio/flutter-course-backend.git
cd flutter-course-backend
```

Нужно установить:

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)
- [Aqueduct](https://aqueduct.io/docs/getting_started/) (для `make run-dev`)

### База PostgreSQL

```bash
cd docker
docker-compose up -d
```

Поднимутся PostgreSQL, [Adminer](http://localhost:8080) и [pgAdmin](http://localhost:8090).

**Создайте БД** с именем `flutter_course_backend` (через Adminer или pgAdmin).

### Сервер API

```bash
cd ../app
make db-upgrade-dev   # миграции (при первом запуске)
make run-dev
```

Сервер слушает **http://localhost:8888** (стандартный порт Aqueduct).

Проверка в браузере или PowerShell:

```text
http://localhost:8888/place
```

Ответ `[]` — нормально: база пустая. Быстрее заполнить скриптом (6 мест Петербурга, по 3 фото):

```powershell
cd M:\project\Nafidina\flutter-course-backend\docker
.\run-api.cmd
# подождать ~20 с
.\seed-places.cmd -ClearTable
```

Если `.ps1` не запускается («выполнение сценариев отключено») — используйте **`.cmd`** (см. выше) или один раз:

`Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`

Или вручную через `app/client.html` / `POST /place`.

## 2. Запустить Flutter-приложение

**Не указывайте** `API_BASE_URL` на публичный стенд, если работаете локально.

| Где запускаете | Куда ходит приложение (по умолчанию) |
|----------------|--------------------------------------|
| Android-эмулятор | `http://10.0.2.2:8888` |
| Windows / Chrome | `http://localhost:8888` |

```bash
cd nafidina_navigator
flutter run
```

Публичный URL из методички (`https://test-backend-flutter.surfstudio.ru`) **часто недоступен (502)** — для сдачи ЛР используйте локальный бекенд.

## 3. Если API недоступен (debug)

При ошибке сети в **debug** показываются **демо-места** (mock) и баннер «Сервер недоступен». Это запасной вариант, не замена сдачи ЛР4.

Чтобы отключить подстановку демо в release-сборке, mock fallback там не включён по умолчанию.

## 4. Эндпоинты (как в приложении)

| Метод | Путь | Назначение |
|-------|------|------------|
| GET | `/place` | Список мест |
| GET | `/place/{id}` | Детали |
| POST | `/filtered_places` | Поиск (`nameFilter`) и категории (`typeFilter`) |

Пример тела фильтра:

```json
{
  "nameFilter": "музей",
  "typeFilter": ["museum", "temple"]
}
```

## 5. Генерация кода в приложении

После правок DTO / Retrofit:

```bash
dart run build_runner build --delete-conflicting-outputs
```
