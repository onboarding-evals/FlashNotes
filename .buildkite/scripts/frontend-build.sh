#!/usr/bin/env bash
# Frontend build + type check — runs the "build" script from frontend/package.json
# ("tsc -p tsconfig.build.json && vite build --mode production"), which performs
# the TypeScript type check and the production bundle.
set -euo pipefail

# Pin pnpm to v9, matching the committed pnpm-lock.yaml (lockfileVersion 9.0);
# pnpm 9 runs dependency build scripts automatically (esbuild/swc need this).
npm install -g pnpm@9
pnpm --version

cd frontend

echo "--- install dependencies"
pnpm install

echo "--- build (tsc type check + vite production build)"
pnpm run build
