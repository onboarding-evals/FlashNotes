#!/usr/bin/env bash
# Backend tests: run migrations + pytest with coverage against a real Postgres.
# Mirrors .github/workflows/test_backend.yml (uv + Python 3.12 + Postgres).
# All config comes from non-secret dummy values defined in .buildkite/ci-compose.yml.
set -euo pipefail

cd "$(dirname "$0")/../.."

COMPOSE="docker compose -f .buildkite/ci-compose.yml"

cleanup() {
  echo "--- Cleaning up containers"
  $COMPOSE down -v --remove-orphans || true
}
trap cleanup EXIT

echo "--- Starting Postgres"
$COMPOSE up -d --wait db

echo "+++ :postgres: Backend tests (prestart migrations + pytest coverage)"
$COMPOSE run --rm backend \
  bash -c "uv run bash prestart.sh && uv run bash tests-start.sh 'Buildkite CI coverage'"
