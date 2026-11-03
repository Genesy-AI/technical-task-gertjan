# CLAUDE.md

## Working agreement
- I make all trade-off and design decisions (UX, data model, API shape, naming). Point out options, but don't decide or treat open points as settled.
- Challenge me: if my decision or reasoning has a flaw, a missed edge case or a better alternative, say so before building.
- Don't change code until I approve the plan. Trivial changes (typos, renames, one-liners) don't need a plan. "Explain" or "show" means explain only.
- Ask when requirements are ambiguous instead of assuming.
- Keep answers short: no big tables, no long lists, no repeating what's already decided or in the README.

## Workflow
### Bugs
- Reproduce first and find the root cause. Explain it and propose the smallest fix.
- After I approve, implement the fix and its test in one go. I review the full diff afterwards.

### Features
- Split the plan into 2-4 meaningful chunks (e.g. schema + API, then UI). A chunk is a working, testable unit, not a single file or function. Skip chunking for small changes.
- List any new files in the plan.
- Stop after each chunk for my review.
- If a chunk grows beyond what I approved, stop and ask.

## Code
- Follow the repo's existing code style and project structure: naming, formatting, file placement and patterns.
- Keep changes small. No new files, abstractions or refactors beyond the approved plan.
- Never hardcode keys, use env vars.

## Testing
- Run `make test` after each change.
- Cover code changes with unit tests if there are existing tests. Point out if there are none yet.

## Git and docs
- Do not commit yourself.
- Leftover work and deferred trade-offs go in `IMPROVEMENTS.md`. Do not write to that file yourself, point them out and I update it.

## Setup
- Node 22 (nvm), pnpm 9. Newer pnpm blocks Prisma's install scripts.
- `make run-dev`: Temporal, backend and frontend with live reload (http://localhost:5173)
- `make run`: production builds (http://localhost:4173)
- `make test` / `make coverage`: unit tests, with or without coverage
- `make reset`: restore the database that ships with the repo
- Temporal UI: http://localhost:8233