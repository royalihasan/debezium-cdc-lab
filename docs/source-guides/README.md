# Source DB CDC prerequisites

| DB | Requirement | Where configured |
|---|---|---|
| PostgreSQL | `wal_level=logical`, `REPLICA IDENTITY FULL`, pgoutput | `sources/postgres/docker-compose.yml`, `init/` |
| MySQL | ROW binlog, GTID, debezium user with REPLICATION grants | `sources/mysql/` |
| SQL Server | SQL Agent + `sp_cdc_enable_db` / `sp_cdc_enable_table` | `sources/mssql/init.sh` |
| Oracle | ARCHIVELOG, supplemental logging, LogMiner user `c##dbzuser` | `sources/oracle/init/01_logminer-setup.sh` |
| MongoDB | Replica set (change streams) | `sources/mongodb/` |
