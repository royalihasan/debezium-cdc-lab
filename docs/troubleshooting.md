# Troubleshooting
- **Connector FAILED**: `curl localhost:8083/connectors/<name>/status | jq` → read `trace`.
- **Port already in use**: only one source at a time (see ports in architecture.md).
- **`cdc-net` not found**: start `common/` first (`make up` does this).
- **Connect build slow/fails**: Dockerfile downloads JMX agent, JDBC sink, Mongo sink from Maven Central.
- **MSSQL / Oracle / MongoDB**: need a one-time `init.sh` after the container is ready.
- **Oracle image pull denied**: `docker login container-registry.oracle.com` and accept the licence.
- **Postgres slot error**: `SELECT pg_drop_replication_slot('debezium');` after recreating connector with a wiped DB.
- **Topic missing for sink**: sinks use `topics`/`topics.regex`; check names in Kafka UI.
