# Apache Kafka with KRaft

Run three Kafka 4.4.0 nodes using the [official Apache image](https://hub.docker.com/r/apache/kafka).
Each node is both a broker and a controller. This local demo uses plaintext
listeners and stores messages in the containers. Removing the containers
discards the demo data.

## Start

From this directory, use Docker Compose v2 or newer with `--wait` support.

```sh
docker compose up -d --wait
docker compose ps
```

Host clients can bootstrap with `127.0.0.1:9092,127.0.0.1:9093,127.0.0.1:9094`.
Clients on the Compose network use `kafka0:9092,kafka1:9092,kafka2:9092`.

## Send and receive a message

Create a topic with a replica on each node. The image includes the Kafka CLI,
so you can run these commands from one terminal without installing Kafka.

```sh
docker compose exec -T kafka0 /opt/kafka/bin/kafka-topics.sh \
  --bootstrap-server kafka0:9092 --create --if-not-exists \
  --topic demo --partitions 1 --replication-factor 3

printf 'hello Kafka\n' | docker compose exec -T kafka1 /opt/kafka/bin/kafka-console-producer.sh \
  --bootstrap-server kafka1:9092 --topic demo

docker compose exec -T kafka2 /opt/kafka/bin/kafka-console-consumer.sh \
  --bootstrap-server kafka2:9092 --topic demo --from-beginning --max-messages 1 --timeout-ms 15000
```

On a fresh cluster, the consumer prints `hello Kafka` and exits.

## Stop

Use `docker compose stop` to keep the containers for later, or
`docker compose down -v` to remove this demo and its anonymous volumes.

## Earlier ZooKeeper example

The [old configuration](legacy/) is retained for historical reference.
The KRaft demo uses a separate Compose project and fresh storage. It does
not migrate old data. If the earlier stack is running, its ports will
conflict with this example. See the [Apache Kafka upgrade guide](https://kafka.apache.org/44/getting-started/upgrade/)
before upgrading an existing cluster.
