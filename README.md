# debezium-cdc-lab

Monorepo consolidating my Debezium CDC stacks: **sources** (Postgres, MySQL, MSSQL, Oracle, MongoDB)
→ Kafka/Debezium → **sinks** (Postgres, MongoDB), with Prometheus + Grafana monitoring.

| Folder | Purpose |
|---|---|
| `common/` | Kafka (KRaft), Schema Registry, Connect (Debezium + JDBC/Mongo sinks), Kafka UI, Prometheus, Grafana |
| `sources/<db>/` | Source DB compose, init SQL, Debezium source connector |
| `sinks/<db>/` | Destination DB compose, sink connector |
| `pipelines/` | Ready source→sink combos (TODO) |
| `docs/` | Per-DB CDC prerequisites |

## Structure
```
debezium-cdc-lab/
├── Makefile                 up / connectors / down
├── common/                  Kafka, Schema Registry, Connect, UIs, Prometheus, Grafana
├── sources/{postgres,mysql,mssql,oracle,mongodb}/
│   ├── docker-compose.yml   DB container (joins network cdc-net)
│   ├── init/                SQL / setup scripts
│   ├── init.sh              (mssql, oracle, mongodb) one-time manual init
│   └── connectors/          source-<db>.json
├── sinks/{postgres,mongodb}/  docker-compose.yml + connectors/sink-<db>.json
├── pipelines/               verified source→sink combos with verify.sh
└── docs/                    architecture, source-guides, migration, troubleshooting
```
Architecture diagram, ports and conventions: [docs/architecture.md](docs/architecture.md).

## Quickstart
Requires Docker with Compose v2, `make`, `curl`, `python3`.
```bash
make up SRC=postgres SINK=mongodb          # common stack + source + sink
make connectors SRC=postgres SINK=mongodb  # register both connectors
bash pipelines/postgres-to-mongodb/verify.sh
make down SRC=postgres SINK=mongodb
```
MSSQL / Oracle / MongoDB sources need their `init.sh` between `up` and `connectors`.

UIs: Kafka UI http://localhost:8080 · Connect http://localhost:8083 · Prometheus http://localhost:9090 · Grafana http://localhost:3000 (admin/admin)

## Status
| Item | State |
|---|---|
| All compose files + connector JSON | syntax-validated (`docker compose config`, `json.tool`) |
| Runtime smoke tests | **not run yet** |
| Oracle | ported, untested, heavy image |
| Grafana dashboards | `Debezium CDC Overview` provisioned (untested against live metrics) |

More: [migration](docs/migration.md) · [troubleshooting](docs/troubleshooting.md) · [source guides](docs/source-guides/README.md)
