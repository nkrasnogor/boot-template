# Boot Template

Reusable autonomous-ready project scaffold with deterministic setup and CI/CD.

## Requirements
- `uv` >= 0.9
- `make`
- Git

## Quickstart
```bash
make setup
```

## Local CI
```bash
make ci
```

## Start A New Project From This Template
1. Clone this repository into a new project directory.
2. Update `README.md` with your project goal.
3. Replace the package/module name from `boot_template` to your project package.
4. Update `pyproject.toml` (`name`, `description`, `version`).
5. Reset `TASKS.md` to your project roadmap and begin delivery.

## Daily workflow
- Create branch: `git checkout -b codex/<topic>`
- Make a small change
- Run `make ci`
- Commit and push

## Release flow
- Push a version tag, for example `v0.1.0`
- GitHub Actions runs CI and publishes a source tarball release
