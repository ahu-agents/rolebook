# 3. Use PostgreSQL

Date: 2026-05-22

## Status

Accepted.

## Decision

Use PostgreSQL as the primary database.

## Rationale

- First-class support in Ecto and the wider Elixir ecosystem.
- Works well with Oban for background jobs once evaluations move
  off-thread.
- Better suited than SQLite for job history, append-only experiment
  records and reporting once Rolebook is deployed as a long-running
  service.
- JSONB columns are useful for raw judge JSON and trace payloads.

## Consequences

- All environments — dev, test and prod — run PostgreSQL.
- Database names are `rolebook_dev`, `rolebook_test` and
  `rolebook_prod`.
