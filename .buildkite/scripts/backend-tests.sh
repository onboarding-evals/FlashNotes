#!/usr/bin/env bash
# Runs the backend tests the way .github/workflows/test_backend.yml does:
# Postgres from docker-compose.test.yml, then prestart.sh and tests-start.sh.
set -euo pipefail

cd "$(dirname "$0")/../../backend"

export COMPOSE_PROJECT_NAME="flashnotes-test-${BUILDKITE_JOB_ID:-local}"
compose() { docker compose -f docker-compose.test.yml "$@"; }

# .env.example holds only placeholder values. Keep an existing .env if present.
[[ -f .env ]] || cp .env.example .env

trap 'compose down -v --remove-orphans' EXIT

echo "--- :postgres: Start Postgres"
compose up -d db

echo "+++ :pytest: Migrate and test"
docker run --rm \
  --network "${COMPOSE_PROJECT_NAME}_default" \
  --volume "$PWD:/backend" \
  --workdir /backend \
  --env POSTGRES_SERVER=db \
  ghcr.io/astral-sh/uv:python3.12-bookworm \
  bash -ec 'uv run bash prestart.sh; uv run bash tests-start.sh "$1"' \
  -- "Coverage for ${BUILDKITE_COMMIT:-local}"
