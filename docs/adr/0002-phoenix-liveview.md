# 2. Use Phoenix LiveView for the app

Date: 2026-05-22

## Status

Accepted.

## Decision

Use Phoenix LiveView for the Rolebook app.

## Rationale

- Server-rendered UI keeps state on the server, which simplifies the
  internal-tool use case.
- Elixir-native: the same language and supervision model from the
  domain code up to the UI.
- Phoenix LiveView is well-suited to internal admin tools — the
  Rolebook UI is operator-facing, not a public consumer surface.
- No React SPA is needed for the MVP, and the added build pipeline,
  state management and API surface would slow MVP delivery.

## Consequences

- The MVP does not ship a separate frontend project.
- API endpoints will be added only when a concrete consumer demands
  them (for example, a CLI or future MCP server).
