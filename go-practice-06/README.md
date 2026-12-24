# Практическая работа № 6. PostgreSQL и SQL

## Окружение
- Windows
- Docker Desktop
- PostgreSQL 17
- Visual Studio Code

## Выполнено
Созданы связанные таблицы projects и tasks.
Реализованы SQL-запросы, JOIN, ограничения,
транзакции и проверочные скрипты.

## Запуск
```powershell
docker compose up -d
docker compose exec db psql -U student -d tasks_lab
```

## Проверки

SQL-скрипты выполняются последовательно от 01 до 07.
Пример запуска на пустой БД:

```powershell
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/sql/01_schema.sql
```

## Проверенные данные
- 2 проекта и 4 задачи после 04_mutations.sql.
- Все пять проверяемых ограничений работают.
- Самостоятельные запросы выполнены.
- Изменения самостоятельной части отменены через ROLLBACK.

## Что осталось сделать
Обязательные задания реализованы.