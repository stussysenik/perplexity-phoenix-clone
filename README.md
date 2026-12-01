# Perplexity Phoenix Clone

Perplexity-style search UI built with Phoenix LiveView. MVP uses mock providers for deterministic, keyless local runs.

## Transparency Artifacts
- `openspec/` - OpenSpec config, project, spec, and change records
- `docs/superpowers/specs/` - design spec
- `docs/superpowers/plans/` - implementation plan
- `JOURNAL.md` - decisions and evidence
- `AGENTS.md` - project operating delta

## Run
```bash
mix setup
mix phx.server
```
Open http://localhost:4000

## Verify
```bash
mix format --check-formatted
mix test
```

## Architecture
- `PerplexityClone.Search.Mock` - deterministic mock sources
- `PerplexityClone.Answer.Mock` - streamed answer chunks with citations
- `PerplexityCloneWeb.SearchLive` - LiveView UI and async stream orchestration
