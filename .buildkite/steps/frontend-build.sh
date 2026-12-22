#!/usr/bin/env bash
# Frontend build + type check: `pnpm run build` runs
# `tsc -p tsconfig.build.json` (type check) then `vite build --mode production`.
# This is the build command documented in the project README / package.json.
set -euo pipefail

cd "$(dirname "$0")/../.."

echo "+++ :typescript: Frontend build & type check (pnpm run build)"
docker compose -f .buildkite/ci-compose.yml run --rm frontend \
  bash -c "npm install -g pnpm && pnpm install && pnpm run build"
