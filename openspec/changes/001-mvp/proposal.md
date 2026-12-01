# Change 001: MVP Perplexity Clone

## Summary
Create a Phoenix LiveView app that accepts a question, retrieves mock sources, and streams a mock answer with citations.

## Non-goals
- Real search/LLM providers in default path.
- User accounts, persistence, billing.
- Production deployment hardening.

## Risks
- Streaming UX can be flaky without clear state model.
- Mock grounding can look fake if citations are arbitrary.

## Verification
- Unit tests for search/answer services.
- LiveView tests for submit, loading, stream, and sources.
- `mix format --check-formatted` and `mix test`.
