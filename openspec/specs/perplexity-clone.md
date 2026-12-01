# Perplexity Clone MVP

## Requirements

### Search Input
- The system SHALL render a query input on the home page.
- The system SHALL submit a non-empty query and reject empty queries.

### Mock Search and Answer
- The system SHALL return mock sources for a query without external API keys.
- The system SHALL produce an answer stream grounded in returned sources.
- Each source SHALL include id, title, url, and snippet.

### LiveView Experience
- The system SHALL show loading/streaming state while answering.
- The system SHALL render answer text incrementally.
- The system SHALL render cited sources alongside the answer.

### Transparency
- The repository SHALL include OpenSpec, superpowers spec/plan, AGENTS, README, and JOURNAL.
- Verification SHALL be executable via `mix test`.
