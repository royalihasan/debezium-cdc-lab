#!/usr/bin/env bash
# MSSQL has no auto-init dir: run after the container is up. Enables CDC on demo.dbo.ORDERS.
set -e
for f in /init/*.sql; do
  docker exec mssql-source /opt/mssql-tools18/bin/sqlcmd -C -S localhost -U sa -P 'Admin123!' -i "$f"
done
docker exec mssql-source /opt/mssql-tools18/bin/sqlcmd -C -S localhost -U sa -P 'Admin123!' -d demo -Q \
 "EXEC sys.sp_cdc_enable_table @source_schema='dbo', @source_name='ORDERS', @role_name=NULL"
