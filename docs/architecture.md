# Architecture

```mermaid
flowchart LR
  subgraph Sources
    PG[(PostgreSQL)]; MY[(MySQL)]; MS[(SQL Server)]; OR[(Oracle)]; MO[(MongoDB)]
  end
  subgraph Kafka platform
    C[Kafka Connect<br/>Debezium source + sink plugins]
    K[[Kafka KRaft]]
    SR[Schema Registry]
  end
  subgraph Sinks
    SPG[(PostgreSQL)]; SMO[(MongoDB)]
  end
  PG & MY & MS & OR & MO --> C --> K --> C
  C --> SPG & SMO
  C -. JMX :9404 .-> P[Prometheus] --> G[Grafana]
  K -. kafka-exporter .-> P
  K --- UI[Kafka UI]
```

## Flow
1. A source DB writes its transaction log (WAL / binlog / CDC tables / LogMiner / oplog).
2. A **Debezium source connector** in Kafka Connect reads it and publishes change events to topics
   named `<topic.prefix>.<schema>.<table>`.
3. A **sink connector** (Debezium JDBC or MongoDB Kafka) consumes the topics and applies upserts/deletes.
4. Prometheus scrapes Connect JMX metrics (`connect:9404`) and Kafka metrics (`kafka-exporter:9308`);
   Grafana shows them.

## Conventions
- One Docker network `cdc-net` (created by `common/`, joined as `external` by every source/sink).
- Container names: `<db>-source`, `<db>-sink`. Connector names: `<db>-source`, `<db>-sink`.
- Topic prefixes: `pg`, `mysql`, `mssql`, `oracle`, `mongo`.
- Connector files: `sources/<db>/connectors/source-<db>.json`, `sinks/<db>/connectors/sink-<db>.json`
  (the Makefile depends on these names).

## Ports
| Service | Host port |
|---|---|
| Kafka (in-network / host) | 9092 / 29092 |
| Schema Registry | 8081 |
| Connect REST / JMX metrics | 8083 / 9404 |
| Kafka UI | 8080 |
| Prometheus / Grafana | 9090 / 3000 |
| Source Postgres / MySQL / MSSQL / Oracle / Mongo | 5432 / 3306 / 1433 / 1521 / 27017 |
| Sink Postgres / Mongo | 5433 / 27018 |

Run only one source at a time unless you change ports (defaults are the DBs' standard ports).
