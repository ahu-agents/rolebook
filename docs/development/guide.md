# Development guide

## Prerequisites

- Elixir 1.18 and OTP 27, or Docker.
- PostgreSQL 18 when running from source without Docker.
- Python 3.12 if you want to run `pre-commit` locally.

## Local setup (from source)

```
mix deps.get
mix ecto.setup
mix phx.server
```

The app is then available at http://localhost:4000 and the health
endpoint at http://localhost:4000/health.

## Local setup (Docker Compose)

```
docker compose up --build
```

This starts a `db` service (PostgreSQL 18) and an `app` service that
runs `mix phx.server` against it.

## Running the tests

```
mix test
```

The test pipeline runs `ecto.create` and `ecto.migrate` automatically.

## Database setup and reset

```
mix ecto.setup     # create, migrate, seed
mix ecto.reset     # drop, recreate, migrate, seed
mix ecto.create
mix ecto.migrate
mix ecto.rollback
```

Database names:

- `rolebook_dev`
- `rolebook_test`
- `rolebook_prod`

## Code style and quality gates

```
mix format
mix test
pre-commit run --all-files
```

Install `pre-commit` once:

```
pip install pre-commit
pre-commit install
```

## No external calls in tests

The test suite is offline-only.

- Real LLM provider calls are forbidden in tests.
- Real OpenClaw calls are forbidden in tests.
- Real judge calls are forbidden in tests.

When the OpenClaw and Judge clients are introduced, they will be
expressed as behaviours with fake test implementations or `Mox`-based
mocks. See [AGENTS.md](../../AGENTS.md) for the testing contract.
