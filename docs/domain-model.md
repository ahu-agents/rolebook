# Rolebook Domain Model

This is the planned domain model. None of the schemas below are
implemented in the base commit. They are documented here so that the
first feature stories can reference them.

## Agent

- `id` — internal identifier.
- `external_id` — OpenClaw agent id, when applicable.
- `name`
- `role` and `objective`
- `owner`
- `lifecycle_status` — one of `draft`, `active`, `probation`, `retired`.
- `snapshot_paths` — pointers to versioned agent-file snapshots.
- `default_model_config` — reference to a Provider Model Config.

## Rule

- Scope: `global`, `agent_specific` or `suite_specific`.
- Kind: `hard_gate` (failure invalidates the run) or `soft_rule`
  (failure lowers the score).
- Versioned. Old versions are kept for reproducibility.

## Provider Model Config

- `provider` — e.g. an LLM vendor identifier.
- `model` — model identifier.
- `thinking_level` — `none`, `minimal`, `low`, `medium`, `high`, `xhigh`.
- `timeout`
- `status` — derived from the most recent provider fitness check.
- `capability_metadata` — context window, supported tool calling, etc.

## Eval Suite

- Linked to an `agent` and an `agent_version`.
- `objective` — what is being evaluated.
- `questions` — the test cases.
- `expected_behavior` — reference answers or behavioral assertions.
- `rubric` — what the judge scores against.
- `pass_threshold`

## Experiment

- An immutable performance review batch.
- Links to `agent_version`, `rule_version`, `suite_version` and the
  set of `model_configs` under test.
- Stores the requested repetitions and seed/session strategy.

## Run

- One execution of `agent × test_case × model_config × repetition`.
- Belongs to an Experiment.
- Carries a fresh deterministic session key.

## Trace

- Raw input.
- Raw output.
- Usage (tokens, requests).
- Tool calls.
- Latency.
- Errors.

## Score

- Belongs to a `Run` and a `Judge`.
- `criterion_scores` — per-criterion numeric scores under the rubric.
- `overall_score`
- `pass` — boolean derived from the suite's pass threshold.
- `rationale` — judge-provided explanation.
- `raw_judge_json` — the raw judge response, preserved verbatim.

## Append-only contract

Experiments, runs, traces and scores are append-only. Mutations are
expressed as new versions, not in-place edits. See
[ADR 0004](adr/0004-append-only-evaluations.md).
