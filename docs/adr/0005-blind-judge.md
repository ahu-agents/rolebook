# 5. Judges are blind

Date: 2026-05-22

## Status

Accepted.

## Decision

Judges must be blind to provider, model, thinking level, cost and
latency when scoring agent responses.

## Rationale

- Judges trained on or familiar with specific models can bias scores
  toward or against those models when provider/model identity is
  visible.
- Cost and latency are operational metrics. Mixing them into the
  quality score muddles the signal Rolebook is trying to capture.
- Cost and latency are analyzed separately in the reporting layer so
  that quality, cost and latency can be traded off explicitly
  (Pareto-style) rather than implicitly inside the judge's
  rationale.

## Consequences

- The judge prompt and judge input payload exclude provider, model,
  thinking level, cost and latency fields.
- Tests will assert that these fields are not present in the rendered
  judge payload.
- Reports surface quality, cost and latency side by side, not blended
  into a single number, unless an operator explicitly defines such a
  composite metric.
