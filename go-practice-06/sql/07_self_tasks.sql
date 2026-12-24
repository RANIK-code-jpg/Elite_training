BEGIN;

    SELECT t.* FROM tasks AS t
    JOIN projects AS p
        ON t.project_id = p.id
    WHERE p.name = 'Учебный бэкенд' AND t.status = 'new'
    ORDER BY t.priority DESC, t.id;

    SELECT p.name, COUNT(t.id) AS tasks_count
    FROM projects AS p
    LEFT JOIN tasks AS t
        ON p.id = t.project_id
    GROUP BY p.name;

    INSERT INTO projects (name)
    VALUES ('Аналитика');

    SELECT p.name, COUNT(t.id) AS tasks_count
    FROM projects AS p
    LEFT JOIN tasks AS t
        ON p.id = t.project_id
    GROUP BY p.name;

    UPDATE tasks
    SET status = 'done'
    WHERE id=1
    RETURNING id, title, status;

ROLLBACK;