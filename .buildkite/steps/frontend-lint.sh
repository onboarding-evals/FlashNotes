#!/usr/bin/env bash
# Frontend lint: biome check.
# Mirrors .github/workflows/lint_frontend.yml (Node 20 + pnpm).
set -euo pipefail

cd "$(dirname "$0")/../.."

echo "+++ :biome: Frontend lint (biome check ./src)"
docker compose -f .buildkite/ci-compose.yml run --rm frontend \
  bash -c "npm install -g pnpm && pnpm install && pnpm exec biome check ./src"
