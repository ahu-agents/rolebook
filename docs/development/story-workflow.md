# Story workflow

Every user-visible change follows this workflow.

1. **Write the user story.** State who the user is, what they want, and
   why. One short paragraph.
2. **Write acceptance criteria.** Concrete, testable bullets.
3. **Add tests first.** Place the user story and acceptance criteria
   directly above the test as a comment block (see template below).
4. **Confirm the expected failure.** Run the new test once and verify
   it fails for the right reason.
5. **Implement the smallest behavior** that makes the test pass.
6. **Update docs** for user-visible behavior (README, `docs/`).
7. **Run quality gates** — `mix format`, `mix test`,
   `pre-commit run --all-files`.
8. **Keep scope locked.** If you discover a larger design issue,
   capture it as a follow-up story instead of solving it
   opportunistically.

## User-story comment template

Use this style at the top of the first test for a story:

```elixir
# User story:
# As an AI agent operator,
# I want to register an agent profile,
# so that Rolebook can track its rules and performance reviews.
#
# Acceptance criteria:
# - The agent has a stable identifier.
# - The agent has a role and lifecycle status.
```

The same template applies to LiveView, controller and context tests.
The story comment is the canonical statement of intent for that test
file.
