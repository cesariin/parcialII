.PHONY: build up down migrate test

build:
	docker compose build

up:
	docker compose up -d

down:
	docker compose down

migrate:
	docker compose run --rm app alembic upgrade head

test:
	docker compose run --rm app pytest -q
