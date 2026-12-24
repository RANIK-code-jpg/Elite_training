# Практическая работа № 7. PostgreSQL и GORM

## Окружение
- Windows
- Go 1.27.2
- PostgreSQL 17
- Docker Desktop
- GORM
- Visual Studio Code

## Выполнено
На основе каркаса реализованы семь функций для чтения,
создания, завершения, фильтрации и удаления задач.

## Запуск
Запустить PostgreSQL из практики № 6.

```powershell
$env:TASKS_DSN = 'host=127.0.0.1 port=55432 user=student password=YOUR_PASSWORD dbname=tasks_lab sslmode=disable'
```

```powershell
go run ./cmd/task-db projects
go run ./cmd/task-db list
go run ./cmd/task-db get 1
go run ./cmd/task-db create 1 "Изучить GORM" 2
go run ./cmd/task-db complete 1
go run ./cmd/task-db by-project 1
go run ./cmd/task-db delete 12
```

## Проверки
```powershell
go fmt ./...
go test ./...
go vet ./...
go build ./...
```

## Проверенные данные
- Создание задачи с приоритетом 2.
- Изменение статуса с new на done.
- Фильтрация задач по проекту.
- Отклонение некорректных данных и неизвестных ID.

## Что осталось сделать
Проверить успешное и повторное удаление тестовой задачи,
если эти сценарии ещё не проверялись.