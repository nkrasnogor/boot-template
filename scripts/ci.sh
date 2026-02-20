#!/usr/bin/env bash
set -euo pipefail

uv sync --all-groups --frozen
uv run ruff format --check .
uv run ruff check .
uv run pytest -q
uv run pre-commit run --all-files --show-diff-on-failure
