# MongoDB with mongo-express

From this directory, run `docker compose up --build -d`. Open
<http://127.0.0.1:8081/> and sign in with `user` and `pass`. Use only
disposable local data with these demo credentials. MongoDB has no published
port. Run `docker compose down` to stop both services and keep the volume.

The UI builds from a pinned [upstream commit](https://github.com/mongo-express/mongo-express/tree/9ff4b4c68b71d0d907715f6306c527b4d1720897)
because the [Docker Official Image](https://hub.docker.com/_/mongo-express)
is deprecated. The first build needs internet access.

MongoDB 8.0 starts with a fresh `mongo_data` volume. The original MongoDB 3.0
files under `/opt/data/mongo_home` stay untouched. Do not mount those files
into MongoDB 8.0. Follow the [MongoDB upgrade instructions](https://www.mongodb.com/docs/manual/release-notes/8.0-upgrade-standalone/)
for each intervening version if you need the old data.
