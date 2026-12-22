#!/usr/bin/env bash
# Frontend build + type check: `pnpm run build` runs
# `tsc -p tsconfig.build.json` (type check) then `vite build --mode production`.
# This is the build command documented in the project README / package.json.
# pnpm is pinned to v9 (matching the repo's lockfileVersion 9.0); pnpm >=10
# hard-fails under CI=true with ERR_PNPM_IGNORED_BUILDS on unapproved dependency
# build scripts, which this project does not configure.
set -euo pipefail

cd "$(dirname "$0")/../.."

echo "+++ :typescript: Frontend build & type check (pnpm run build)"
docker compose -f .buildkite/ci-compose.yml run --rm frontend \
  bash -c "npm install -g pnpm@9 && pnpm install && pnpm run build"
