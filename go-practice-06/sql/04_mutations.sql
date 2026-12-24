BEGIN;

INSERT INTO tasks(project_id, title, priority)
SELECT id, 'Протестировать API', 1
FROM projects
WHERE name = 'Мобильный клиент'
RETURNING *;

UPDATE tasks
SET status = 'done'
WHERE title = 'Изучить Go'
RETURNING *;

UPDATE tasks
SET priority = 2
WHERE title = 'Написать API' AND priority = 3
RETURNING id, title, priority;

DELETE FROM tasks
WHERE title = 'Временная задача'
RETURNING *;

COMMIT;

SELECT t.id, t.title, p.name AS project_name, t.status, t.priority
FROM tasks AS t
JOIN projects AS p
ON t.project_id = p.id
ORDER BY t.id;