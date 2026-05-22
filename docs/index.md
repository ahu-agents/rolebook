# Rolebook documentation

Rolebook is a self-hosted Phoenix application for managing AI agents as a
digital workforce.

## Current scope

The current repository base only includes:

- Phoenix app shell
- database baseline
- documentation
- CI
- Docker Compose

The product modules described below are planned, not built.

## Planned product workflow

1. Register an AI agent.
2. Define its role and objective.
3. Assign global and agent-specific rules.
4. Register provider/model/thinking configurations.
5. Run provider fitness checks.
6. Define evaluation suites.
7. Run performance reviews.
8. Store traces and judge scores.
9. Compare model/agent configurations over time.

## Documentation map

- [Architecture (arc42-lite)](architecture.md)
- [Domain model](domain-model.md)
- [Development guide](development/guide.md)
- [Story workflow](development/story-workflow.md)
- [Architecture decision records](adr)
