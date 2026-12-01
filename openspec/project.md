# Project Context

## Purpose
Build a transparent Perplexity-style clone in Phoenix LiveView. Users ask a question, see sources, and receive a streaming answer grounded in those sources.

## Tech Stack
- Elixir 1.18 / OTP 27
- Phoenix 1.8 + LiveView
- Tailwind CSS / esbuild
- No Ecto in MVP (in-memory state)

## Conventions
- Small atomic commits with clear messages.
- OpenSpec artifacts under `openspec/`.
- Superpowers specs/plans under `docs/superpowers/`.
- Journal decisions in `JOURNAL.md`.
- Run `mix test` and `mix format --check-formatted` before done claims.

## Domain
- Query: user question.
- Sources: title, url, snippet, relevance.
- Answer: streamed chunks referencing sources.
- Provider: behaviour with mock implementation; real providers future.

## Constraints
- Default path works without secrets/API keys.
- No fake success claims; tests/logs are evidence.
- Keep UI functional and readable before polish.
