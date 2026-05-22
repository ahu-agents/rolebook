# Rolebook Architecture

This document follows an arc42-lite outline. It describes the target
shape of the system. Only the base Phoenix app exists in this commit.

## 1. Introduction and Goals

Rolebook is an HRIS and performance management system for AI agents.

It manages:

- agent profiles
- roles
- rulebooks
- prompt and agent-file versions
- provider/model/thinking capabilities
- evaluation suites
- experiments
- runs
- traces
- judge scores
- reports

Initial runtime target:

- OpenClaw agents

## 2. Quality Goals

1. **Reproducibility** — every performance review must be reproducible
   from stored inputs. Runs, traces and judge scores are append-only and
   linked to immutable agent, rule, suite and model-config versions.
2. **Auditability** — operators must be able to answer "what was scored,
   by which judge, on which agent version, with which model" without
   guesswork.
3. **Fair evaluation** — judges must be blind to provider, model,
   thinking level, cost and latency to reduce bias. Cost and latency are
   analyzed separately.
4. **Local-first operation** — Rolebook should run on a developer
   laptop with Docker Compose. No SaaS dependency is required.
5. **Fast MVP delivery** — keep the surface area small, prefer
   Phoenix LiveView and Ecto defaults over custom abstractions.
6. **Clear agent safety boundaries** — Rolebook reads from OpenClaw and
   stores results. It does not silently mutate agent files, memories or
   workspaces during evaluation.

## 3. Scope and Context

Users:

- **Agent owner** — defines the agent profile, role, rules and reviews
  performance over time.
- **Developer/operator** — runs and maintains the Rolebook deployment.
- **Judge model** — an LLM that scores responses under a rubric.
- **OpenClaw gateway** — executes agents.
- **LLM providers** — back the agents and the judge.

External systems:

- OpenClaw
- LLM provider APIs
- local filesystem for agent snapshots
- PostgreSQL
- optional future MCP clients

## 4. Solution Strategy

Phoenix LiveView application with PostgreSQL.

Core concepts:

- Agent Directory
- Rulebook
- Provider Inventory
- Evaluation Suites
- Experiments
- Runs
- Traces
- Scores
- Reports

Evaluations will later run asynchronously, likely via Oban. The base
commit does not include job scheduling.

## 5. Building Block View

Only the base Phoenix shell exists in this commit. The blocks below
describe the planned modules.

### Web UI

`RolebookWeb` LiveViews and controllers. Server-rendered, internal-tool
oriented.

### Agent Registry

`Rolebook.Agents`. Agent profiles, lifecycle status, snapshot paths,
default model configuration.

### Rulebook

`Rolebook.Rulebook`. Global, agent-specific and suite-specific rules,
versioned, marked as hard gates or soft rules.

### Provider Inventory

`Rolebook.Providers`. Provider, model and thinking configurations and
their capability/status metadata.

### Evaluation Engine

`Rolebook.Evals`. Suites, experiments, runs and traces.

### OpenClaw Adapter

A behaviour and a fake test client today; later a real HTTP client
based on Req.

### Judge Engine

`Rolebook.Judging`. Blind scoring of responses against a rubric.

### Reporting

`Rolebook.Reports`. Aggregates pass rate, scores, cost, latency,
variance and Pareto comparisons across experiments.

### Persistence

`Rolebook.Repo` (Ecto/PostgreSQL).

## 6. Runtime View

### Provider Fitness Check

1. User configures provider/model/thinking.
2. Rolebook schedules or starts a probe.
3. Probe calls OpenClaw with a minimal test prompt.
4. Result is stored as model capability status.

### Performance Review

1. User selects agent, suite, model configs and repetitions.
2. Rolebook creates an experiment.
3. Runs are executed with fresh deterministic session keys.
4. OpenClaw responses, usage and tool calls are stored.
5. Judge jobs evaluate responses.
6. Reports aggregate scores, pass rate, cost, latency and variance.

## 7. Deployment View

MVP deployment:

- `app` container (Phoenix release).
- `db` container (PostgreSQL).
- optional external OpenClaw gateway.

No Kubernetes targets in scope.

## 8. Architecture Decisions

See [docs/adr](adr).

## 9. Risks and Technical Debt

- **Judge bias** — judges may favor familiar styles. Mitigated by
  blinding and rubric design.
- **Provider API changes** — provider SDKs and endpoints change
  frequently.
- **OpenClaw response format changes** — adapter must isolate parsing.
- **Workspace/memory contamination** — runs must use fresh session
  keys; Rolebook must not silently rewrite agent files during reviews.
- **Accidental cost explosion** — large experiments can be expensive.
  Operators need explicit confirmation and cost previews.
- **Overengineering before MVP** — avoid abstractions that have not
  been demanded by at least two concrete features.
- **Unsafe storage of prompts, memories or secrets** — never accept
  real secrets in fixtures; encrypt provider credentials.

## 10. Glossary

- **Agent** — a registered AI worker tracked by Rolebook.
- **Rulebook** — the set of rules governing one or more agents.
- **Interview Kit** — the bundle of suite, rules and model configs
  used to evaluate an agent at one point in time.
- **Performance Review** — a recorded evaluation of an agent against
  an interview kit, producing scores and a report.
- **Provider Fitness Check** — a probe that verifies a
  provider/model/thinking combination is reachable and behaves as
  expected.
- **Judge** — an LLM that scores agent responses under a blind rubric.
- **Trace** — the raw record of a single agent execution: input,
  output, usage, tool calls, latency and errors.
- **Score** — a judge's structured evaluation of one trace.
- **Experiment** — an immutable batch of runs grouped under a single
  performance review.
