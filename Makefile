# Region is pinned explicitly — never rely on the dev creds' ap-southeast-1 default (E0-12).
export AWS_REGION ?= ap-northeast-1

.DEFAULT_GOAL := help

.PHONY: help sync lint fmt typecheck test ingest dev down db-up db-down

help: ## List targets
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN{FS=":.*?## "}{printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

sync: ## Create .venv (Python 3.12) and install workspace + dev tools
	uv sync

lint: ## Ruff lint
	uv run ruff check .

fmt: ## Ruff format
	uv run ruff format .

typecheck: ## Pyright
	uv run pyright

test: ## Pytest
	uv run pytest

db-up: ## Start local Postgres 16 + pgvector
	docker compose up -d db

db-down: ## Stop local Postgres
	docker compose down

ingest: ## Run ingest against local Postgres (same psycopg path as Fargate) — STUB
	@echo "TODO (E1/E3): run ingest container locally against local Postgres"

dev: ## Run the API/frontend locally — STUB
	@echo "TODO (E1/E2): run FastAPI + web locally"

down: ## Tear the whole AWS stack down to ~\$$0 idle — STUB
	@echo "TODO (E2): terraform destroy / make down"
