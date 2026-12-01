# Perplexity Phoenix Clone

Perplexity-style search UI built with Phoenix LiveView. The MVP uses mock providers so it runs locally with no API keys.

## Transparency Artifacts
- `openspec/` - OpenSpec config, project, spec, and change records
- `docs/superpowers/specs/` - design spec
- `docs/superpowers/plans/` - implementation plan
- `JOURNAL.md` - decisions and evidence
- `AGENTS.md` - project operating delta

## Stack
- Elixir 1.18 / OTP 27
- Phoenix 1.8 + LiveView
- No Ecto (in-memory mock flow)

## Run
```bash
mix setup
mix phx.server
```
Open [http://localhost:4000](http://localhost:4000).

## Verify
```bash
mix format --check-formatted
mix test
```

## Architecture
- `PerplexityClone.Search.Mock` - deterministic mock sources
- `PerplexityClone.Answer.Mock` - streamed answer chunks with citations
- `PerplexityClone.SearchService` - query validation and orchestration
- `PerplexityCloneWeb.SearchLive` - LiveView UI, async chunk streaming, source rendering
