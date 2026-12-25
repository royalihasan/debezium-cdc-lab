# Debezium Connect (all source connectors) + JDBC sink + MongoDB sink + Prometheus JMX exporter
FROM quay.io/debezium/connect:2.7.3.Final
USER root
RUN mkdir -p /opt/jmx && \
    curl -fsSL -o /opt/jmx/jmx_prometheus_javaagent.jar \
      https://repo1.maven.org/maven2/io/prometheus/jmx/jmx_prometheus_javaagent/1.0.1/jmx_prometheus_javaagent-1.0.1.jar
COPY connect-jmx.yml /opt/jmx/connect-jmx.yml
# Debezium JDBC sink (Postgres/MySQL/MSSQL/Oracle targets)
RUN curl -fsSL https://repo1.maven.org/maven2/io/debezium/debezium-connector-jdbc/2.7.3.Final/debezium-connector-jdbc-2.7.3.Final-plugin.tar.gz \
      | tar -xz -C /kafka/connect
# MongoDB Kafka sink connector
RUN mkdir -p /kafka/connect/mongo-sink && \
    curl -fsSL -o /kafka/connect/mongo-sink/mongo-kafka-connect-all.jar \
      https://repo1.maven.org/maven2/org/mongodb/kafka/mongo-kafka-connect/1.13.0/mongo-kafka-connect-1.13.0-all.jar
USER kafka
