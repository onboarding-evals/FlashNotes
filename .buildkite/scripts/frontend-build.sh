#!/usr/bin/env bash
# Frontend build + type check — runs the "build" script from frontend/package.json
# ("tsc -p tsconfig.build.json && vite build --mode production"), which performs
# the TypeScript type check and the production bundle.
set -euo pipefail

npm install -g pnpm
pnpm --version

cd frontend

echo "--- install dependencies"
pnpm install

echo "--- build (tsc type check + vite production build)"
pnpm run build
