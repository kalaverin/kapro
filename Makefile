.PHONY: venv lint test publish upgrade

venv:
	@uv venv --clear
	@uv sync --all-packages --no-default-groups

lint:
	@uv run --quiet \
  pre-commit run \
    --config etc/pre-commit.yaml \
    --all

test:
	@PYTHONASYNCIODEBUG=1 \
	uv run --quiet \
	pytest \
		-rs \
		-svvv \
		--cov src \
		--cov-report term-missing

publish:
	@rm -rf dist/ || true
	@uv build
	@uv run uv-publish --repo kapro
	@rm -rf dist/ || true

upgrade:
	@uvx uv-bump
	@uv lock --upgrade --refresh
	@uvx pre-commit autoupdate --config etc/pre-commit.yaml
	@make venv

%:
	@just $@

.DEFAULT_GOAL := lint
