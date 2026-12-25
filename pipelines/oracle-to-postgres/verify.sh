#!/usr/bin/env bash
set -euo pipefail
echo "INSERT INTO products(name,weight) VALUES ('verify-item',1); COMMIT;" | docker exec -i oracle-source sqlplus -s debezium/dbz@//localhost:1521/ORCLPDB1
for i in $(seq 1 30); do
  n=$(docker exec postgres-sink psql -U postgres -d sink -tAc "select count(*) from products_replica where name='verify-item'" 2>/dev/null || echo 0)
  [ "${n:-0}" -ge 1 ] && { echo "OK"; exit 0; }
  sleep 3
done
echo FAIL; exit 1
