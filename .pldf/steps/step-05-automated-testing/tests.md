# Тесты: step-05-automated-testing

## Автоматические (основной deliverable этапа)

```bash
# Unit + widget
flutter test

# Integration (эмулятор/устройство должно быть запущено)
flutter test integration_test
```

**Ожидаемый результат**: все тесты passed; `flutter analyze` без ошибок.

## Покрытие сценариев

| Сценарий | Тип теста |
|----------|-----------|
| Repository offline-first | unit |
| Favorites persist | unit |
| PlaceCard UI | widget |
| Список → детали → избранное | integration |
| Онбординг первый запуск | integration |
| Офлайн список | integration |

## Ручные тесты

- [ ] Запуск полного набора на CI или локально перед сдачей проекта
- [ ] Проверка flaky-тестов (повторить integration 3 раза)
