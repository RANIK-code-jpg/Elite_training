DO $$
DECLARE
    project_count INTEGER;
    task_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO project_count
    FROM projects;

    SELECT COUNT(*) INTO task_count
    FROM tasks;
    
    IF project_count !=2 OR task_count !=4
        THEN
        RAISE EXCEPTION 'Неверное количество проектов: % и заданий: %', project_count, task_count;
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM tasks
        WHERE title = 'Изучить Go' AND status = 'done'
    ) THEN
        RAISE EXCEPTION 'Статус задачи не был изменен';
    END IF;
    
    IF NOT EXISTS(
        SELECT 1 
        FROM tasks AS t
        JOIN projects AS p 
            ON t.project_id = p.id
        WHERE t.title = 'Протестировать API' AND p.name = 'Мобильный клиент' AND t.status = 'new'
    ) THEN
        RAISE EXCEPTION 'Задача не был добавлена правильно';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM tasks
        WHERE title = 'Временная задача'
    ) THEN 
        RAISE EXCEPTION 'Задача не был удалена';
    END IF;

    IF EXISTS(
        SELECT 1
        FROM tasks AS t
        LEFT JOIN projects AS p
        ON t.project_id = p.id
        WHERE p.id IS NULL
    ) THEN
        RAISE EXCEPTION 'Есть задача, не связанная с проектами';
    END IF;

    RAISE NOTICE 'OK: 2 проекта, 4 задачи, JOIN, INSERT, UPDATE, DELETE';
END $$;