# Source: PostgreSQL
- Container `postgres-source` (:5432, db `demo`), `wal_level=logical`.
- `init/`: `orders` (CDC demo), `users`/`posts` (from old repo). Runs automatically on first start.
- Connector: `connectors/source-postgres.json` → topics `pg.public.orders`.
- Gotcha: tables need `REPLICA IDENTITY FULL` to emit full "before" images.
