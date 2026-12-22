#!/usr/bin/env bash
# Frontend lint — mirrors .github/workflows/lint_frontend.yml
set -euo pipefail

# Node 20 is preinstalled on the hosted agent. Pin pnpm to v9, matching the
# committed pnpm-lock.yaml (lockfileVersion 9.0); pnpm 9 runs dependency build
# scripts automatically, which later tooling (esbuild/swc/biome) requires.
npm install -g pnpm@9
pnpm --version

cd frontend

echo "--- install dependencies"
pnpm install

echo "--- biome check"
pnpm exec biome check ./src
