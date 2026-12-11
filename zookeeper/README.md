# Three-node ZooKeeper ensemble

Run `make start` from this directory with Docker Compose v2 or newer. The three
official ZooKeeper 3.9.7 containers elect a leader and two followers. All run on
one machine, so this is a local demonstration of coordination, not host failover.

Run `make test` to list the root through a second node. For an interactive
session, run `make cli` and enter these commands:

```text
create /example hello
get /example
quit
```

Connect from the host at `127.0.0.1:2181,127.0.0.1:2182,127.0.0.1:2183`.
Use `make stop` and `make start` to reuse the same containers and their data.
The example uses image-provided anonymous volumes. Recreating the containers
can leave those volumes detached. Use dedicated persistent volumes for real data.

The [previous Swarm files](legacy/) document the old 3.5.6 deployment.
Keep existing ensembles and their data separate from this demo.
For Kafka, see the [KRaft example](../kafka/).
