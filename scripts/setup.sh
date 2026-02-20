#!/usr/bin/env bash
set -euo pipefail

uv sync --all-groups --frozen
uv run pre-commit install --install-hooks --hook-type pre-commit --hook-type pre-push
