# Sink: MongoDB
- Container `mongo-sink` (:27018), db `sink`, collection `orders`.
- `connectors/sink-mongodb.json`: MongoDB Kafka sink with the Debezium Postgres CDC handler, topic `pg.public.orders`.
  Use a different handler (`…rdbms.mysql.MysqlHandler`, etc.) for other sources.
