# Local MongoDB replica set

Start three MongoDB 8.0 members with `docker compose up -d`. The one-time
`mongosetup` service initializes a new replica set after all three members
respond. It exits successfully on an already initialized member. Check
`docker compose logs mongosetup` if election takes longer than expected.

Connect from inside the Compose network and check the three roles:

```sh
docker compose exec -T mongo1 mongosh --quiet \
  'mongodb://mongo1,mongo2,mongo3/?replicaSet=rs' \
  --eval 'rs.status().members.map(m => [m.name, m.stateStr])'
```

Wait for one PRIMARY and two SECONDARY members before testing replication.
No database ports are published. This local demo has no authentication.
Use only disposable data and keep untrusted clients off the network.

Run `docker compose down` to stop the demo. The named volumes survive.
This example uses a separate project from the old MongoDB 3.x cluster.
Do not attach old database files directly to MongoDB 8.0.
