SELECT id, title, priority
FROM tasks
WHERE status = 'new' AND priority >=2
ORDER BY priority DESC, id;

SELECT t.id, t.title, p.name, t.status, t.priority
FROM tasks AS t
JOIN projects AS p
    ON t.project_id = p.id
ORDER BY p.name, t.id;

SELECT p.name, COUNT(t.id) AS tasks_count
FROM projects AS p
LEFT JOIN tasks AS t
    ON p.id = t.project_id
GROUP BY p.name;