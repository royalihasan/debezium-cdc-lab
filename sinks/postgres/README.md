# Sink: PostgreSQL
- Container `postgres-sink` (:5433, postgres/postgres, db `sink`).
- `connectors/sink-postgres.json`: Debezium JDBC sink, upsert + delete, topics matching `(pg|mysql|mssql)…orders` → table `orders_replica` (case-insensitive match).
