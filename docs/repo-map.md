# Repository Map

Use this file to describe ownership boundaries once a real project exists.

## Ownership Template

- `src/api/`: request handling, contracts, validation, transport concerns
- `src/persistence/`: storage adapters, queries, transactions, migrations
- `docs/`: human-readable source-of-truth docs
- `specs/`: task or feature context
- `tools/`: helper assets used by humans and agents
- `.agents/skills/`: project-local reusable workflows
- `.codex/agents/`: reusable subagent roles

## Rule

When a directory has special constraints, add a nested `AGENTS.md` there instead of overloading the root file.
