#!/usr/bin/env bash
# Backend lint — mirrors .github/workflows/lint_backend.yml
set -euo pipefail

# Install uv (standalone binary; manages its own Python toolchain).
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
# Match the Python version the project pins in GitHub Actions.
export UV_PYTHON=3.12

uv --version

cd backend

echo "--- ruff format --check --diff"
uv run ruff format src --check --diff

echo "--- ruff check"
uv run ruff check src
