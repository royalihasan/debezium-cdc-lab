# Source: MySQL 8
- Container `mysql-source` (:3306, root/root). ROW binlog + GTID enabled via `command:`.
- `init/`: creates `debezium` user, `demo` DB, tables (CUSTOMERS, PRODUCTS, …). Auto-runs on first start.
- Connector: `connectors/source-mysql.json` → topics `mysql.demo.<table>`.
