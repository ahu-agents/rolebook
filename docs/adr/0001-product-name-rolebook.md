# 1. Product name: Rolebook

Date: 2026-05-22

## Status

Accepted.

## Context

The product manages roles, rules, performance reviews and agent
records for AI agents. The name needs to be:

- short and pronounceable,
- HR-flavored without being too literally human-HR,
- distinct from existing tools in the LLM observability / eval space.

## Decision

Use **Rolebook**.

## Rationale

- It manages **roles**, **rules**, **reviews** and **records** — the
  word "rolebook" captures all four cleanly.
- It is short, neutral, easy to type and works as a top-level
  namespace (`Rolebook`, `:rolebook`, `rolebook_dev`).

## Rejected alternatives

- **Agentixir** — fun Elixir codename, but it reads as a framework
  rather than a product.
- **Staffroom** — strong HR metaphor, but high risk of naming
  collisions with HR/SaaS products.
- **LLMIS** — too narrow ("LLM information system") and bureaucratic.
- **AIIS** — too generic.
- **oc-eval** — too narrow; positions the product as just an
  OpenClaw eval runner, which is only one of its responsibilities.
