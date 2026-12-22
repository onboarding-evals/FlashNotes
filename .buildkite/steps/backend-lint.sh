#!/usr/bin/env bash
# Backend lint: ruff format check + ruff lint.
# Mirrors .github/workflows/lint_backend.yml (uv + Python 3.12).
set -euo pipefail

cd "$(dirname "$0")/../.."

echo "+++ :ruff: Backend lint (ruff format --check + ruff check)"
docker compose -f .buildkite/ci-compose.yml run --rm backend \
  bash -c "uv run ruff format src --check --diff && uv run ruff check src"
