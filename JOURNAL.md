# Journal

## 2026-12-01 - MVP bootstrap
- **Context**: Empty workspace requested a Perplexity-style Phoenix LiveView clone with transparent artifacts.
- **Decision**: Use Phoenix 1.8 LiveView, no Ecto, mock search/answer adapters, and in-memory async chunk streaming.
- **Why**: Delivers a runnable clone without secrets while keeping provider boundaries adapter-ready.
- **Evidence**:
  - `mix test test/perplexity_clone/search_service_test.exs` - 2 tests, 0 failures
  - `mix test test/perplexity_clone_web/live/search_live_test.exs` - 3 tests, 0 failures
  - `mix format --check-formatted` - pass
  - `mix test` - 10 tests, 0 failures

## 2026-12-01 - Transparency workflow
- **Decision**: Added OpenSpec artifacts (`openspec/`) and obra/superpowers spec/plan docs (`docs/superpowers/`).
- **Why**: Make scope, decisions, and execution path inspectable in-repo.
- **Evidence**: Commit `625e68c docs(spec): add mvp transparency artifacts`.
