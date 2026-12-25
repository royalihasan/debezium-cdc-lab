#!/usr/bin/env bash
set -euo pipefail
docker exec postgres-source psql -U postgres -d demo -c "INSERT INTO orders VALUES (100,9,now(),5.00,'verify-item')"
for i in $(seq 1 20); do
  n=$(docker exec mongo-sink mongosh --quiet sink --eval 'db.orders.countDocuments({item:"verify-item"})')
  [ "$n" -ge 1 ] && { echo "OK: row replicated to MongoDB"; exit 0; }
  sleep 3
done
echo "FAIL: row not found in MongoDB"; exit 1
