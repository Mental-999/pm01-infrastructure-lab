# S2-02 — Вариант 2.5, LogiTrans / Склад №5 / LT-25

## Схема и таблица
- Схема: `s2_lt`
- Таблица: `s2_lt.shipments`
- Поля: `tracking`, `destination`
- Тестовая строка: `LT-25-TEST-001` → `Склад №5`

## Матрица прав

| Роль | SELECT | INSERT | UPDATE | DELETE |
|---|---|---|---|---|
| `s2_lt_readonly` | ✅ | ❌ | ❌ | ❌ |
| `s2_lt_app` | ✅ | ✅ | ✅ | ✅ |

## Проверка через SET ROLE

### `s2_lt_readonly`
- SELECT — успешно
- INSERT — отказ (`permission denied`)
- UPDATE — отказ
- DELETE — отказ

### `s2_lt_app`
- SELECT — успешно
- INSERT — успешно (в транзакции, ROLLBACK)
- UPDATE — успешно (в транзакции, ROLLBACK)
- DELETE — успешно (в транзакции, ROLLBACK)

## Откат тестовых данных
Все изменяющие операции выполнены внутри `BEGIN ... ROLLBACK`.
После проверки таблица содержит только `LT-25-TEST-001`.

## API health
`curl -i http://127.0.0.1:8080/api/health` → HTTP/1.1 200 OK
