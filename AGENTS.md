# AGENTS.md

## Project Delta
- Stack: Elixir 1.18, Phoenix 1.8 LiveView, no Ecto for MVP.
- Goal: Perplexity-style search UI with streaming mock answers and citations.
- Transparency: OpenSpec in `openspec/`, plans/specs in `docs/superpowers/`, decisions in `JOURNAL.md`.
- Workflow: small atomic commits, tests before claims, verify with `mix test` and `mix format --check-formatted`.
- No secrets committed; real providers are future adapters behind env config.
