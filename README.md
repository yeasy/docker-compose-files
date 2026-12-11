# Docker Compose examples

Use [Docker Compose](https://docs.docker.com/compose/install/) with support for
`docker compose up --wait`. Each directory is a separate project. Run commands
from the example directory and keep demo credentials on your own machine.
For a Docker introduction in Chinese, see [Docker Practice](https://github.com/yeasy/docker_practice).

## Local examples

| Example | What to try |
| --- | --- |
| [HAProxy](haproxy_web/) | Refresh localhost:8080 to see three [simple-web](https://github.com/yeasy/simple-web) counters take turns. View statistics on port 7070. |
| [NGINX authentication](nginx/nginx_auth/) | Sign in through the proxy on port 80. The backend has no published port. |
| [MongoDB Web UI](mongo_webui/) | Explore MongoDB 8.0 with mongo-express on port 8081. The demo uses a fresh volume. |
| [MongoDB replica set](mongo_cluster/) | Inspect a primary and two secondaries on a private network. |
| [Apache Kafka](kafka/) | Send and receive a replicated message on a three-node KRaft cluster. |
| [ZooKeeper](zookeeper/) | Create and read a znode across a three-member ensemble. |

For example, from the repository root:

```sh
cd haproxy_web
docker compose up -d --wait
curl http://127.0.0.1:8080/
docker compose down
```

HAProxy and NGINX authentication use a pinned [simple-web image](https://hub.docker.com/r/yeasy/simple-web)
for AMD64 and ARM64. The first run downloads the images.

## Other configurations

These examples cover different software generations. Check their versions,
port bindings and storage paths before starting them.

- [Hyperledger Fabric](hyperledger_fabric/) includes [3.1.4](hyperledger_fabric/v3.1.4/) and historical versions going back to 0.6.0.
- [NGINX](nginx/) covers HTTPS, mutual TLS and gRPC. The [two-proxy demo](nginx/nginx_grpc_2/)
  verifies both TLS hops. Its keys are public test fixtures for local use only.
- [Redis](redis/) runs on an internal network with no host ports. In the
  `redis` directory, run `docker compose up -d --wait` and then
  `docker compose exec redis-cli redis-cli -h redis-server ping` to see `PONG`.
- [Registry mirror](registry_mirror/) uses Redis as a cache.
- [Discuz](discuz_php_apache_mysql/) uses Apache and MySQL.
- [WordPress](lnmp_wordpress/) uses NGINX, PHP and MySQL.

### [Codex CLI](codex_docker/)

Run Codex CLI inside Docker with the in-container sandbox at `workspace-write`.
This developer tool mounts the current workspace, persists host `~/.codex` and
mounts `~/.gitconfig` read-only when available. Mounting `~/.ssh` is opt-in.

To use it as your default `codex` command:

```sh
mkdir -p ~/bin
ln -sf /absolute/path/to/docker-compose-files/codex_docker/bin/codex ~/bin/codex
codex
```

## Historical examples

These configurations remain at their original paths for reference. Some
depend on [retired image formats](https://docs.docker.com/engine/deprecated/#pushing-and-pulling-with-image-manifest-v2-schema-1),
obsolete services or elevated host privileges. Do not deploy them.

- [Consul discovery and Registrator](consul-discovery/)
- [Elasticsearch, Logstash and Kibana 6](elk/) and [NetFlow on Elasticsearch 1.7](elk_netflow/)
- [MongoDB 3.0 to Elasticsearch](mongo-elasticsearch/)
- [Packetbeat and Kibana dashboards](packetbeat_elk/)
- [Spark 1.6](spark_cluster/)
- [Kafka with ZooKeeper](kafka/legacy/) and [ZooKeeper 3.5.6 on Swarm](zookeeper/legacy/)
