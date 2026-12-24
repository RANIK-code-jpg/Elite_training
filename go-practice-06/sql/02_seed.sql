BEGIN;

TRUNCATE TABLE tasks, projects RESTART IDENTITY;

INSERT INTO projects (name)
VALUES ('Учебный бэкенд'),
       ('Мобильный клиент');

INSERT INTO tasks (project_id, title, priority)
SELECT id, 'Написать API', 3
FROM projects
WHERE name = 'Учебный бэкенд';

INSERT INTO tasks(project_id, title, priority)
SELECT id, 'Изучить Go', 2
FROM projects
WHERE name = 'Учебный бэкенд';

INSERT INTO tasks(project_id, title, priority)
SELECT id, 'Временная задача', 1
FROM projects
WHERE name = 'Учебный бэкенд';

INSERT INTO tasks(project_id, title, status, priority)
SELECT id, 'Настроить Flutter', 'done', 2
FROM projects
WHERE name = 'Мобильный клиент';

COMMIT; 