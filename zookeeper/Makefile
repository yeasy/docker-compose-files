.PHONY: download start stop restart zookeeper cli test

download:
	docker compose pull

start:
	docker compose up -d --wait --wait-timeout 120

stop:
	docker compose stop

restart:
	docker compose restart
	docker compose up -d --wait --wait-timeout 120

zookeeper:
	docker compose exec zookeeper1 bash

cli:
	docker compose exec zookeeper1 zkCli.sh -server zookeeper1:2181,zookeeper2:2181,zookeeper3:2181

test:
	docker compose exec -T zookeeper1 zkCli.sh -server zookeeper2:2181 ls / | grep -E '^\[.*zookeeper.*\]$$'
