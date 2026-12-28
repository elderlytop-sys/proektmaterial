INSERT INTO practice.request_statuses(status_name)
VALUES ('Новая'), ('В работе'), ('Завершена')
ON CONFLICT (status_name) DO NOTHING;

INSERT INTO practice.services(service_name, base_price)
VALUES ('Консультация', 1000.00), ('Настройка системы', 2500.00)
ON CONFLICT (service_name) DO NOTHING;

INSERT INTO practice.clients(full_name, phone, email)
VALUES ('Иванов Иван Иванович', '+70000000001', 'ivanov@example.test'),
       ('Петров Пётр Петрович', '+70000000002', 'petrov@example.test')
ON CONFLICT (phone) DO NOTHING;

INSERT INTO practice.service_requests(client_id, service_id, status_id, description)
SELECT c.client_id, s.service_id, st.status_id, 'Демонстрационная заявка'
FROM practice.clients c
CROSS JOIN practice.services s
CROSS JOIN practice.request_statuses st
WHERE c.phone = '+70000000001'
  AND s.service_name = 'Консультация'
  AND st.status_name = 'Новая'
  AND NOT EXISTS (
      SELECT 1 FROM practice.service_requests r
      WHERE r.client_id = c.client_id AND r.description = 'Демонстрационная заявка'
  );
