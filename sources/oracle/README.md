# Source: Oracle EE 21c (LogMiner)
- Image from `container-registry.oracle.com` (login + licence needed, ~10 GB). First start takes 10–20 min.
- When logs show `DATABASE IS READY TO USE!`, run `bash sources/oracle/init.sh` from the repo root:
  enables ARCHIVELOG (restarts DB), supplemental logging, creates `c##dbzuser`, then `debezium.products`.
- Connector: `connectors/source-oracle.json` → topic `oracle.DEBEZIUM.PRODUCTS`.
- Sink for this source: `pipelines/oracle-to-postgres/sink-oracle-products.json`.
- Status: ported from the old repo, untested on Debezium 2.7.
