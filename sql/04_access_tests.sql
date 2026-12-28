-- Запускать отдельными сессиями под соответствующими логинами.
-- 1. Под practice_reader: запрос должен выполниться.
SELECT * FROM practice.service_requests;

-- 2. Под practice_reader: изменение должно завершиться отказом в доступе.
-- UPDATE practice.service_requests SET status_id = 2 WHERE request_id = 1;

-- 3. Под practice_operator: чтение и добавление заявки разрешены.
SELECT * FROM practice.clients;
-- INSERT INTO practice.service_requests(client_id, service_id, status_id, description)
-- VALUES (1, 1, 1, 'Проверка прав оператора');

-- 4. Под practice_operator: изменение статуса разрешено.
-- UPDATE practice.service_requests
-- SET status_id = 2, updated_at = CURRENT_TIMESTAMP
-- WHERE request_id = 1;

-- 5. Под practice_operator: изменение описания не должно быть разрешено.
-- UPDATE practice.service_requests SET description = 'Изменено' WHERE request_id = 1;

-- 6. Проверка эффективных прав администратора:
SELECT grantee, table_schema, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'practice'
ORDER BY grantee, table_name, privilege_type;
