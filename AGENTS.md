# AGENTS.md

This file is the coding-agent contract for Rolebook. Human and AI
contributors both follow it. If a rule below conflicts with a story
prompt, this file wins unless the prompt explicitly overrides it.

## Project Goal

Rolebook is a self-hosted Phoenix application for managing AI agents as
a digital workforce.

It should help operators:

1. Register AI agents.
2. Define roles and objectives.
3. Manage global and agent-specific rules.
4. Track prompt and agent-file versions.
5. Register provider/model/thinking configurations.
6. Run provider fitness checks.
7. Define evaluation suites.
8. Run performance reviews.
9. Store traces and judge scores.
10. Compare model and agent configurations over time.

## Hard Rules

- Follow TDD for user-visible behavior.
- Write tests before implementation for feature stories.
- Work only on the requested story or story batch.
- Do not add adjacent features.
- Do not silently change architecture decisions. If a change is
  needed, open or update an ADR.
- Do not commit real API keys.
- Do not commit private prompts, private agent memory, production
  workspace snapshots or customer data.
- Use synthetic fixtures only.
- Do not make external network calls in tests.
- Do not call real LLM providers in tests.
- Do not call real OpenClaw instances in tests.
- Use fake clients or `Mox`-based behaviours.
- Do not implement MCP, auth, multi-tenancy or billing unless a
  reviewed story explicitly changes scope.
- Do not claim production readiness.
- Public files must be normal readable multiline files. No
  single-line dumps, no minified blobs in tracked source.

## Active Architecture

Rolebook is a small modular Phoenix monolith.

Initial contexts planned (none implemented yet):

- `Rolebook.Agents`
- `Rolebook.Rulebook`
- `Rolebook.Providers`
- `Rolebook.Evals`
- `Rolebook.Judging`
- `Rolebook.Reports`
- `RolebookWeb`

Keep domain modules separate from LiveViews and controllers. Web
concerns (params, rendering, flash, redirects) stay in `RolebookWeb`.
Business logic lives in the `Rolebook.*` contexts.

## Testing Expectations

Every story must include tests.

Use:

- `Rolebook.DataCase` for contexts and schemas.
- `RolebookWeb.ConnCase` and `Phoenix.LiveViewTest` for web routes and
  LiveViews.
- Fake clients or `Mox` for external systems.
- No external network calls in tests.

## Required Local Checks

```
mix format
mix test
pre-commit run --all-files
```

If coverage tooling is added:

```
mix coveralls
```

## Branch Naming For Agent Work

Use:

```
agent/<provider>/<topic-slug>
```

Examples:

```
agent/codex/repo-base
agent/claude/architecture-docs
agent/opus/provider-inventory
```

## Story Workflow

1. User story documented.
2. Functional test written directly below the user story comment.
3. Test failure confirmed for expected reason.
4. Smallest implementation written.
5. Docs updated when user-visible behavior changes.
6. Security review performed.
7. Required gates run.

See [docs/development/story-workflow.md](docs/development/story-workflow.md)
for the comment template.

## AI Authoring Contract

Agent-authored commits should keep changes small and reviewable.

Commit messages should include a trailer of the form:

```
Model: <model-name>
Thinking level: <none|minimal|low|medium|high|xhigh>
```

## Scope Lock

If a larger design issue is discovered while working on a story,
document a follow-up story or open an ADR. Do not solve it
opportunistically inside an unrelated change.

## Security Boundaries

- No real secrets in the repository.
- No real customer data in the repository.
- No private agent memories in the repository.
- No real provider calls in tests.
- No real OpenClaw calls in tests.
- No automatic mutation of OpenClaw agents during evaluation. Rolebook
  reads state and stores results; it does not silently rewrite agent
  files, prompts or memories as part of a review.

## Naming

- Project: **Rolebook**
- Repo: `rolebook`
- OTP app: `:rolebook`
- Root module: `Rolebook`
- Web module: `RolebookWeb`
- Database names: `rolebook_dev`, `rolebook_test`, `rolebook_prod`
