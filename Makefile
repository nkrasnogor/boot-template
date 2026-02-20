.PHONY: setup ci format lint test hooks

setup:
	./scripts/setup.sh

ci:
	./scripts/ci.sh

format:
	uv run ruff format .
	uv run ruff check --fix .

lint:
	uv run ruff format --check .
	uv run ruff check .
	uv run pre-commit run --all-files --show-diff-on-failure

test:
	uv run pytest -q

hooks:
	uv run pre-commit install --install-hooks --hook-type pre-commit --hook-type pre-push
