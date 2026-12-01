# Perplexity Clone MVP Design

## Goal
Deliver a working Perplexity-style Phoenix LiveView app with mock search and streaming answers, fully transparent in-repo artifacts.

## Architecture
- **Phoenix LiveView UI**: `SearchLive` owns query, loading, answer chunks, and sources assigns.
- **Domain boundary**: `PerplexityClone.Search` behaviour returns sources; `PerplexityClone.Answer` behaviour streams answer chunks.
- **Mock adapters**: deterministic mock search based on query keywords; mock answer composes chunks referencing source ids.
- **Streaming**: LiveView starts async task; chunks sent via `send/2` and appended to assigns.

## Data Shapes
- Source: `%{id: "1", title: "...", url: "...", snippet: "..."}`
- Answer chunk: `%{text: "...", citation_ids: ["1"]}` or plain text chunk.

## Error Handling
- Empty query shows validation message, no async task.
- Provider errors set error assign and stop loading.

## Testing
- Unit tests for mock providers/services.
- LiveView tests: render form, submit query, assert sources and streamed answer appear.
- Format check and full test run.

## Non-goals
- Real external providers, persistence, auth, deployment.
