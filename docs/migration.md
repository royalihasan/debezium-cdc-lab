# Migration from the old repos

| Old repo (`royalihasan/…`) | Now in | Notes |
|---|---|---|
| dockerized-setup-kafka-connect-postgres-debezium-stack | `sources/postgres/` | `users`/`posts` tables kept in `init/02_users_posts.sql`; new `orders` table added |
| …-mysql-debezium-stack | `sources/mysql/` | init SQL copied; Redpanda compose dropped (Kafka is shared) |
| …-mssql-debezium-stack | `sources/mssql/` | init SQL copied; CDC per-table enable moved to `init.sh` |
| …-oracle-debezium-stack | `sources/oracle/` | LogMiner script + `products` SQL copied; large binaries (instant client, JDBC plugin tar) NOT copied — Connect image downloads the JDBC sink itself |

Changes vs old setups: Zookeeper → KRaft, Debezium 1.9/latest → pinned 2.7.3.Final,
`database.server.name` → `topic.prefix`, `database.history.*` → `schema.history.internal.*`,
duplicated Kafka stacks → one `common/` stack, plus Prometheus/Grafana and MongoDB.

Dropped (not migrated): the Java `Main.java`/`pom.xml` stubs, `.idea/`, `request.http` files.
`_import/` holds raw copies for reference and is gitignored; delete when satisfied.

Remaining steps: smoke-test each pipeline, commit, push as a new repo, add a pointer to it in the old
READMEs and archive them.
