#!/usr/bin/env bash
# Frontend lint — mirrors .github/workflows/lint_frontend.yml
set -euo pipefail

# Node 20 is preinstalled on the hosted agent; install pnpm the same way the
# project's GitHub Actions workflow does.
npm install -g pnpm
pnpm --version

cd frontend

echo "--- install dependencies"
pnpm install

echo "--- biome check"
pnpm exec biome check ./src
