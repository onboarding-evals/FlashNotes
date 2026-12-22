#!/usr/bin/env bash
# Backend tests — mirrors .github/workflows/test_backend.yml
# Spins up Postgres via the project's docker-compose.test.yml, runs migrations
# and seed data, then the pytest suite with coverage.
set -euo pipefail

# Install uv (standalone binary; manages its own Python toolchain).
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
export UV_PYTHON=3.12

uv --version

cd backend

# The app and the test DB container read configuration from .env. The committed
# .env.example carries only local/dummy values (local Postgres creds, a dummy AI
# key); the AI provider is mocked in the tests, so no real secrets are required.
cp .env.example .env

cleanup() {
  docker compose -f docker-compose.test.yml down -v --remove-orphans || true
}
trap cleanup EXIT

echo "--- start Postgres"
docker compose -f docker-compose.test.yml down -v --remove-orphans
docker compose -f docker-compose.test.yml up -d db

echo "--- migrate + seed (prestart.sh waits for the DB)"
uv run bash prestart.sh

echo "--- run tests"
uv run bash tests-start.sh "Coverage for ${BUILDKITE_COMMIT:-local}"
