# Debezium Connect already ships every Debezium source connector and the Debezium JDBC sink.
# This adds the Aiven OpenSearch sink connector to the plugin path.
FROM quay.io/debezium/connect:3.7.1.Final

ARG OPENSEARCH_CONNECTOR_VERSION=4.1.0

RUN curl -sfL "https://github.com/Aiven-Open/opensearch-connector-for-apache-kafka/releases/download/v${OPENSEARCH_CONNECTOR_VERSION}/opensearch-connector-for-apache-kafka-${OPENSEARCH_CONNECTOR_VERSION}.tar" \
      | tar -x -C "$KAFKA_CONNECT_PLUGINS_DIR"
