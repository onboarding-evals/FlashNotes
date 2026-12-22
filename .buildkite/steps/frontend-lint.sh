#!/usr/bin/env bash
# Frontend lint: biome check.
# Mirrors .github/workflows/lint_frontend.yml (Node 20 + pnpm).
# pnpm is pinned to v9 (the version matching the repo's lockfileVersion 9.0):
# pnpm >=10 hard-fails under CI=true with ERR_PNPM_IGNORED_BUILDS on this repo's
# unapproved dependency build scripts, which this project does not configure.
set -euo pipefail

cd "$(dirname "$0")/../.."

echo "+++ :biome: Frontend lint (biome check ./src)"
docker compose -f .buildkite/ci-compose.yml run --rm frontend \
  bash -c "npm install -g pnpm@9 && pnpm install && pnpm exec biome check ./src"
