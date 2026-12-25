#!/usr/bin/env bash
# Run once the DB is healthy ("DATABASE IS READY TO USE!" in `docker logs oracle-source`).
# Enables ARCHIVELOG + LogMiner user, then creates the demo table in ORCLPDB1.
set -e
docker exec oracle-source bash /init/01_logminer-setup.sh
docker exec -i oracle-source sqlplus debezium/dbz@//localhost:1521/ORCLPDB1 < sources/oracle/init/02_inventory.sql
