# 2. Проектирование базы данных

## 2.1. Сущности
- `clients` — клиенты.
- `services` — справочник услуг.
- `request_statuses` — справочник статусов.
- `service_requests` — заявки клиентов.

## 2.2. Связи
Один клиент может иметь много заявок (1:N). Одна услуга может встречаться во многих заявках (1:N). Один статус может быть назначен многим заявкам (1:N).

```mermaid
erDiagram
    CLIENTS ||--o{ SERVICE_REQUESTS : creates
    SERVICES ||--o{ SERVICE_REQUESTS : describes
    REQUEST_STATUSES ||--o{ SERVICE_REQUESTS : defines
    CLIENTS {
        bigint client_id PK
        varchar full_name
        varchar phone UK
        varchar email
    }
    SERVICES {
        bigint service_id PK
        varchar service_name UK
        numeric base_price
    }
    REQUEST_STATUSES {
        smallint status_id PK
        varchar status_name UK
    }
    SERVICE_REQUESTS {
        bigint request_id PK
        bigint client_id FK
        bigint service_id FK
        smallint status_id FK
        timestamp created_at
        text description
    }
```

## 2.3. Правила целостности
Для каждой таблицы определён первичный ключ. В таблице заявок внешние ключи ссылаются на клиента, услугу и статус. Телефон клиента и наименование услуги уникальны. Цена услуги не может быть отрицательной. Дата создания заявки обязательна.
