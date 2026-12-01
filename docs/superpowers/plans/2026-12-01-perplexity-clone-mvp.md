# Perplexity Clone MVP Implementation Plan

> **For agentic workers:** Execute task-by-task, verify each step, keep commits atomic.

**Goal:** Build a working Perplexity-style Phoenix LiveView MVP with mock streaming answers.

**Architecture:** Phoenix LiveView UI calls domain service; service uses mock search and answer providers; answer streams by messages to LiveView.

**Tech Stack:** Elixir 1.18, Phoenix 1.8 LiveView, Tailwind/esbuild, ExUnit.

## Global Constraints
- No Ecto/database for MVP.
- Default run requires no API keys/secrets.
- Small atomic commits; tests before done claims.

---

### Task 1: Scaffold
**Files:** generated Phoenix app files.
- [ ] Run `mix phx.new . --app perplexity_clone --module PerplexityClone --no-ecto --no-mailer --no-dashboard --no-gettext --install`.
- [ ] Verify app compiles and default tests pass.

### Task 2: Domain
**Files:**
- Create: `lib/perplexity_clone/search.ex`
- Create: `lib/perplexity_clone/search/mock.ex`
- Create: `lib/perplexity_clone/answer/mock.ex`
- Create: `lib/perplexity_clone/search_service.ex`
- Test: `test/perplexity_clone/search_service_test.exs`
- [ ] Write failing service tests.
- [ ] Implement mock providers and service.
- [ ] Run targeted tests.

### Task 3: LiveView UI
**Files:**
- Modify: `lib/perplexity_clone_web/router.ex`
- Create: `lib/perplexity_clone_web/live/search_live.ex`
- Modify: `lib/perplexity_clone_web/components/layouts/*` as needed
- Test: `test/perplexity_clone_web/live/search_live_test.exs`
- [ ] Write failing LiveView tests.
- [ ] Implement search form, loading, stream, sources.
- [ ] Run targeted tests.

### Task 4: Verify
- [ ] `mix format --check-formatted`
- [ ] `mix test`
- [ ] Update README/JOURNAL, commit.
