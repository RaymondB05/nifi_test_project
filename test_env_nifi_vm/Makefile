# ============================================
# Makefile — Déploiement NiFi & Registry sur VM
# ============================================

include .env
export $(shell sed 's/=.*//' .env)

# ============================================
# Vérifications préliminaires
# ============================================
check-docker:
	@command -v docker >/dev/null 2>&1 || { \
		echo ""; \
		echo "Error: 'docker' CLI not found."; \
		exit 1; \
	}
	@command -v docker-compose >/dev/null 2>&1 || { \
		echo ""; \
		echo "Error: 'docker-compose' CLI not found."; \
		exit 1; \
	}
	@echo "Docker & Docker Compose found."

create-volumes:
	@echo "Creating Docker volumes..."
	@docker volume create nifi_registry_database >/dev/null 2>&1 || true
	@docker volume create nifi_registry_flow_storage >/dev/null 2>&1 || true
	@docker volume create nifi_database_repository >/dev/null 2>&1 || true
	@docker volume create nifi_flowfile_repository >/dev/null 2>&1 || true
	@docker volume create nifi_content_repository >/dev/null 2>&1 || true
	@docker volume create nifi_provenance_repository >/dev/null 2>&1 || true
	@docker volume create nifi_nar_extensions >/dev/null 2>&1 || true
	@docker volume create nifi_python_extensions >/dev/null 2>&1 || true
	@docker volume create nifi_conf >/dev/null 2>&1 || true
	@docker volume create nifi_state >/dev/null 2>&1 || true
	@docker volume create nifi_logs >/dev/null 2>&1 || true
	@docker volume create nifi_toolkit >/dev/null 2>&1 || true
	@echo "Volumes created."

# ============================================
# Build des images
# ============================================
build:
	@echo "Building Docker images..."
	docker build -t nifi:$(NIFI_IMAGE_TAG) ./docker/nifi
	docker build -t nifi-registry:$(REGISTRY_IMAGE_TAG) ./docker/registry
	docker build -t nifi-toolkit:$(TOOLKIT_IMAGE_TAG) ./docker/toolkit

# ============================================
# Déploiement via docker-compose
# ============================================
up: check-docker create-volumes build
	@echo "Starting containers..."
	docker-compose up -d

down:
	@echo "Stopping containers..."
	docker-compose down

restart:
	@echo "Restarting containers..."
	docker-compose down
	docker-compose up -d

# ============================================
# Supervision
# ============================================
status:
	@docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

logs-nifi:
	@docker logs -f nifi-test

logs-registry:
	@docker logs -f nifi-registry-test

logs-toolkit:
	@docker logs -f nifi-toolkit-test

# ============================================
# Nettoyage
# ============================================
cleanup:
	@echo "Removing containers, networks, and volumes..."
	docker-compose down -v
