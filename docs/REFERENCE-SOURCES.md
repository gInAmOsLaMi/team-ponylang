# Pony reference sources

Use `ponylang-coding-source/` as the first local reference for Pony APIs, implementation examples, dependency selection, test conventions, and protocol behavior.

The directory includes Pony and Corral sources plus ecosystem projects for HTTP, WebSocket servers, PostgreSQL, parsing, testing, logging, package management, and documentation. Read the relevant project before inventing a parallel abstraction or downloading another copy.

## Workflow

1. Search the local source for the type, function, package, or protocol being designed.
2. Record the file path, symbol, and any capability or lifecycle constraint in the design or research artifact.
3. Check the project's tests and current `corral.json` for dependency and verification conventions.
4. Use `web-research` only when the local evidence is insufficient, then save the cited result under `research/`.

`repo/MANIFEST.md` records the main source commits. Existing checkouts are preserved; a different version is a deliberate upgrade, not an invisible replacement.
