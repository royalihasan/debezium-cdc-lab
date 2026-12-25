# Source: SQL Server
- Container `mssql-source` (:1433, sa / `Admin123!`), SQL Agent on (required for CDC).
- No auto-init: wait ~30s after start, then `bash sources/mssql/init.sh` (creates `demo`, tables, enables CDC on ORDERS).
- Connector: `connectors/source-mssql.json` → topics `mssql.demo.dbo.ORDERS`.
