# Rolebook

[![CI](https://github.com/ahu-agents/rolebook/actions/workflows/ci.yml/badge.svg)](https://github.com/ahu-agents/rolebook/actions/workflows/ci.yml)
[![Elixir](https://img.shields.io/badge/elixir-1.18-purple)](https://elixir-lang.org)
[![Phoenix](https://img.shields.io/badge/phoenix-1.7-orange)](https://www.phoenixframework.org)
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

## What is Rolebook

Rolebook is a self-hosted Phoenix application for managing AI agents as a
digital workforce. It stores agent profiles, roles, rules,
provider/model/thinking capabilities, evaluation suites, judge
configurations, performance reviews, traces, scores and historical
comparisons.

Rolebook is not:

- a generic chat app
- an LLM provider
- an OpenClaw replacement
- an observability-only tool
- a production HR system for humans
- a tool that should mutate agent behavior during evaluation

Rolebook is:

- an agent system of record
- an evaluation and performance-review tool
- initially focused on OpenClaw agents
- local-first and auditable

## What works today

- Phoenix application skeleton.
- PostgreSQL-backed local app.
- Basic health endpoint.
- Project documentation scaffold.
- CI, Docker Compose and testing baseline.

Nothing else is implemented yet. The product modules below are planned,
not built.

## Planned MVP scope

- Agent Directory
- Rulebook
- Provider/Model/Thinking Inventory
- Provider Fitness Checks
- Evaluation Suites
- Experiments
- Runs
- Traces
- Blind Judge Scores
- Reports and Pareto comparisons

## Quick start

### Prerequisites

- Elixir 1.18 and OTP 27 (matches CI), or Docker.
- PostgreSQL 18 (only when running from source without Docker).

### Run with Docker Compose

```
docker compose up --build
```

The app will be available at http://localhost:4000 and the health
endpoint at http://localhost:4000/health.

### Run from source

```
mix deps.get
mix ecto.setup
mix phx.server
```

### Run the tests

```
mix test
```

## Development

```
mix format
mix test
pre-commit run --all-files
```

Install `pre-commit` once with:

```
pip install pre-commit
pre-commit install
```

## Documentation

- [Product docs home](docs/index.md)
- [Architecture (arc42-lite)](docs/architecture.md)
- [Domain model](docs/domain-model.md)
- [Development guide](docs/development/guide.md)
- [Story workflow](docs/development/story-workflow.md)
- [Contributing](CONTRIBUTING.md)
- [Agent contract (AGENTS.md)](AGENTS.md)
- [Architecture decision records](docs/adr)

## Safety

- Use synthetic agent data for development and tests.
- Do not commit real API keys.
- Do not commit real customer data.
- Do not commit private prompts, private agent memories or production
  workspace snapshots.
- Tests must not make external network calls.
- LLM provider calls must be faked in tests.
- OpenClaw calls must be faked in tests.
- Judge calls must be faked in tests.

## License

MIT. See [LICENSE](LICENSE).
