# 4. Evaluations are append-only

Date: 2026-05-22

## Status

Accepted.

## Decision

Experiments, runs, traces and scores are append-only. Edits are
expressed by creating new versions, not by mutating prior records.

## Rationale

- **Auditability** — operators must be able to answer "what was scored
  on which agent version with which rules and which judge".
- **Historical comparison** — Pareto comparisons across time only work
  if past results are not silently rewritten.
- **Reproducibility** — fixing a bug in a judge or rubric must not
  invalidate the historical record of what the judge actually said.

## Consequences

- Schemas for experiments, runs, traces and scores will not accept
  updates to substantive fields. Soft metadata (notes, tags) may be
  edited, but the evaluation content itself is immutable.
- Re-running an evaluation creates a new experiment, not an update to
  an existing one.
