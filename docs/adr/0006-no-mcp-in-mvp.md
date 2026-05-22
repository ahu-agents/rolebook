# 6. No MCP server in the MVP

Date: 2026-05-22

## Status

Accepted.

## Decision

Do not implement an MCP (Model Context Protocol) server in the MVP
base.

## Rationale

- Scope discipline: the MVP must first prove the core flows —
  agent registry, rulebook, provider inventory, evaluation suites and
  blind judging.
- The CLI and Web UI are sufficient consumers for the MVP. An API can
  be added when a concrete consumer demands it.
- A future MCP surface should likely be read-only first
  (browse agents, suites, runs, scores), with write access added only
  after the safety boundaries are well understood.

## Consequences

- The base ships no MCP code, behaviours or transports.
- When MCP is reconsidered, a new ADR will record the scope and the
  read-vs-write decision.
