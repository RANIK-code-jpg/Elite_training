# Практическая работа № 7. PostgreSQL и GORM

Консольное приложение для управления задачами и проектами
в PostgreSQL с использованием GORM.

## Запуск

1. Запустить PostgreSQL из практики № 6:

docker compose up -d

2. Перейти в папку практики № 7 и задать параметры подключения:

$env:TASKS_DSN = 'host=127.0.0.1 port=55432 user=student password=YOUR_PASSWORD dbname=tasks_lab sslmode=disable'

## Команды

go run ./cmd/task-db projects
go run ./cmd/task-db list
go run ./cmd/task-db get 1
go run ./cmd/task-db create 1 "Изучить GORM" 2
go run ./cmd/task-db complete 1
go run ./cmd/task-db by-project 1
go run ./cmd/task-db delete 12

## Проверки

go test ./...
go vet ./...
go build ./...