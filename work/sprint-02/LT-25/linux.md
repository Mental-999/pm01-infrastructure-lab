# Вариант 2.5 — LogiTrans / Склад №5 / LT-25

## Параметры ресурса
- Путь: `/opt/pm01-s2/status.txt`
- Содержимое: `unit=LT-25`

## Матрица прав (этап: после создания файла, до выдачи ACL)

| Категория | Права |
|---|---|
| Владелец (root) | rw- |
| Группа (root) | r-- |
| Остальные | r-- |

Фактическая проверка: `ls -l /opt/pm01-s2/status.txt`

## Выдача ACL
```bash
sudo setfacl -m u:testuser:r /opt/pm01-s2/status.txt

getfacl /opt/pm01-s2/status.txt
sudo setfacl -x u:testuser /opt/pm01-s2/status.txt

```

Проверка: `getfacl /opt/pm01-s2/status.txt` — запись `user:testuser` отсутствует.

## check-service.sh

Скрипт проверяет наличие файла и точное совпадение содержимого с `unit=LT-25`.

### Запуск 1 (успех)
```
OK: /opt/pm01-s2/status.txt contains correct unit=LT-25
$? = 0
```

### Запуск 2 (ошибка)
```
FAIL: expected 'unit=LT-25', got 'unit=WRONG'
$? = 2
```

## Вывод
Ресурс настроен, права проверены, ACL выдан и отозван, скрипт работает корректно.

