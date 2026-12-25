# make up SRC=postgres SINK=mongodb | make connectors SRC=postgres SINK=mongodb | make down
SRC ?= postgres
SINK ?= mongodb
COMPOSE = docker compose
REG = common/scripts/register-connector.sh

up:
	$(COMPOSE) -f common/docker-compose.yml up -d --build
	$(COMPOSE) -f sources/$(SRC)/docker-compose.yml up -d
	$(COMPOSE) -f sinks/$(SINK)/docker-compose.yml up -d

connectors:
	$(REG) sources/$(SRC)/connectors/source-$(SRC).json
	$(REG) sinks/$(SINK)/connectors/sink-$(SINK).json

down:
	-$(COMPOSE) -f sinks/$(SINK)/docker-compose.yml down -v
	-$(COMPOSE) -f sources/$(SRC)/docker-compose.yml down -v
	$(COMPOSE) -f common/docker-compose.yml down -v

.PHONY: up connectors down
