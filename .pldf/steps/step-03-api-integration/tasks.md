# Задачи: step-03-api-integration

## Инфраструктура сети

- [ ] `dio`, `json_annotation`, `json_serializable`, `build_runner` в pubspec
- [ ] `lib/core/network/dio_client.dart` — baseUrl, timeouts, interceptors (логирование в debug)
- [ ] `lib/core/network/api_constants.dart` — `BASE_URL` (env/flavor или const для учебного стенда)
- [ ] `lib/core/di/injection.dart` — get_it: регистрация Dio

## DTO и data source

- [ ] `PlaceDto`, `CategoryDto`, `PlacesResponseDto` по OpenAPI schemas
- [ ] `PlacesRemoteDataSource`:
  - [ ] `GET /v1/places` — query: `q`, `categoryIds`
  - [ ] `GET /v1/places/{placeId}`
  - [ ] `GET /v1/categories`
- [ ] Мапперы DTO → domain Place/Category

## Repository

- [ ] `places_remote_data_source.dart`
- [ ] Обновить `PlacesRepositoryImpl`: при online — remote; при ошибке — fallback на mock (до step-04)
- [ ] Обработка ошибок: timeout, 4xx/5xx — SnackBar / inline error на экранах

## UI

- [ ] Индикатор загрузки на списке и деталях
- [ ] Pull-to-refresh на списке (опционально)
- [ ] Поиск и фильтры передают параметры в `GET /v1/places`

## Конфигурация

- [ ] Документировать URL mock-сервера или Postman collection для учебной группы
- [ ] Не коммитить секреты; только публичный demo API
