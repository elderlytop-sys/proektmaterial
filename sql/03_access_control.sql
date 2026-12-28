-- Выполнять администратором БД. Пароли задаются отдельно и безопасно.
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'practice_operator') THEN
        CREATE ROLE practice_operator NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'practice_reader') THEN
        CREATE ROLE practice_reader NOLOGIN;
    END IF;
END
$$;

REVOKE ALL ON SCHEMA practice FROM PUBLIC;
GRANT USAGE ON SCHEMA practice TO practice_operator, practice_reader;

-- Оператор: чтение справочников, чтение/добавление заявок,
-- изменение только статуса (status_id) и даты обновления.
GRANT SELECT ON practice.clients, practice.services, practice.request_statuses
TO practice_operator;
GRANT SELECT, INSERT ON practice.service_requests TO practice_operator;
GRANT UPDATE (status_id, updated_at) ON practice.service_requests
TO practice_operator;

-- Наблюдатель: только чтение.
GRANT SELECT ON ALL TABLES IN SCHEMA practice TO practice_reader;

-- Права на последовательности для вставки строк оператором.
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA practice TO practice_operator;

-- Настройки для будущих таблиц, создаваемых владельцем схемы.
ALTER DEFAULT PRIVILEGES IN SCHEMA practice
GRANT SELECT ON TABLES TO practice_reader;
ALTER DEFAULT PRIVILEGES IN SCHEMA practice
GRANT SELECT, INSERT ON TABLES TO practice_operator;
ALTER DEFAULT PRIVILEGES IN SCHEMA practice
GRANT USAGE, SELECT ON SEQUENCES TO practice_operator;

-- Пример включения реальных логинов в групповые роли:
-- GRANT practice_operator TO operator_login;
-- GRANT practice_reader TO auditor_login;
