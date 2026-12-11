.PHONY: download start stop restart kafka cli

download:
	docker compose pull

start:
	docker compose up -d --wait

stop:
	docker compose stop

restart:
	docker compose restart

kafka cli:
	docker compose exec -w /opt/kafka kafka1 bash
