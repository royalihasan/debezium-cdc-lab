# common/
Shared stack (`docker compose -f common/docker-compose.yml up -d --build`).
- `connect/Dockerfile`: Debezium Connect 2.7.3 + Debezium JDBC sink + MongoDB sink + JMX exporter agent.
- `connect/connect-jmx.yml`: JMX → Prometheus rules.
- `monitoring/`: `prometheus.yml`, Grafana datasource provisioning (dashboards auto-loaded from `grafana/dashboards/` (folder "CDC Lab"): `debezium-overview.json` — lag, throughput, CUD rates, queue, consumer lag).
- `scripts/register-connector.sh <file.json>`: idempotent PUT to Connect (`CONNECT_URL` overridable).
