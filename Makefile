PROJECT_NAME=devops-portfolio
COMPOSE_FILE=docker/docker-compose.yaml

.PHONY: build up down logs clean

build:
	docker compose -f $(COMPOSE_FILE) build

up:
	docker compose -f $(COMPOSE_FILE) up -d

down:
	docker compose -f $(COMPOSE_FILE) down

logs:
	docker compose -f $(COMPOSE_FILE) logs -f

clean:
	docker compose -f $(COMPOSE_FILE) down -v
	docker system prune -f
