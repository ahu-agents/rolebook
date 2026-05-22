# Contributing to Rolebook

Thanks for the help. A few non-negotiables:

- Read [AGENTS.md](AGENTS.md). It is the coding contract for both
  human and AI contributors.
- Follow the [story workflow](docs/development/story-workflow.md):
  user story → acceptance criteria → tests first → smallest
  implementation → docs → quality gates.
- Keep pull requests small and focused. One story per PR is ideal.
- Update the docs (`README.md`, `docs/`) whenever user-visible
  behavior changes.
- Run the local quality gates before opening a PR:

  ```
  mix format
  mix test
  pre-commit run --all-files
  ```

- Do not commit real secrets, real customer data, real provider keys,
  private prompts or private agent memories. Use synthetic fixtures.
- Do not introduce external network calls in tests. Real LLM, judge
  and OpenClaw calls are forbidden in the test suite.
- Do not expand scope into MCP, authentication, multi-tenancy or
  billing without an explicit, reviewed story.

If you find a larger design issue while working on a story, capture
it as a follow-up issue or ADR rather than fixing it
opportunistically.
