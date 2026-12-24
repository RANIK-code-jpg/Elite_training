DO $$
BEGIN
    BEGIN 
        INSERT INTO tasks (project_id, title, priority)
        VALUES (999999, 'Тестовая задача', 1);

            RAISE EXCEPTION 'Внешний ключ не работает';
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'OK: внешний ключ работает';
    END;

    BEGIN 
        INSERT INTO tasks (project_id, title, priority)
        VALUES (1, 'Тестовая задача', 9);

            RAISE EXCEPTION 'Огрничение приоритета не работает';
    EXCEPTION 
        WHEN check_violation THEN
            RAISE NOTICE 'OK: ограничение приоритета работает';
    END;

    BEGIN 
        INSERT INTO tasks (project_id, title, priority)
        VALUES (1, '', 2);

            RAISE EXCEPTION 'Ограничение названия не работает';
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'ОК: ограничение названия работает';
    END;

    BEGIN 
        DELETE FROM projects
        WHERE name = 'Учебный бэкенд';

            RAISE EXCEPTION 'Ограничение удаления проекта со связанными задачами не работает';
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'OK: ограничение удаления проекта со связанными задачами работает';
    END;

    BEGIN 
        INSERT INTO projects (name)
        VALUES ('Учебный бэкенд');

            RAISE EXCEPTION 'Ограничение уникального имени не работает';
    EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'OK: ограниечние уникального имени работает';
    END;

    IF (SELECT COUNT(*) FROM projects)!=2 OR (SELECT(COUNT(*)) FROM tasks)!= 4 THEN
        RAISE EXCEPTION 'Количество зписей изменилось после тестов';
        END IF;

    RAISE NOTICE 'OK: все пять ограничений работают';
END $$;