# Claude To Codex Map

This repository adapts a Claude-style layout to current Codex conventions.

## Direct Translation

- Root `CLAUDE.md` -> root `AGENTS.md`
- Local `CLAUDE.md` files -> local `AGENTS.md` files
- `docs/` -> unchanged
- `tools/` -> unchanged
- `src/` -> unchanged

## Codex-Native Additions

- `.agents/skills/` for project-local skills
- `.codex/agents/` for project-local custom subagents
- `specs/` for task-specific context that should not live forever in architecture docs

## Notes

- Codex reads `AGENTS.md` files through the active working path.
- Keep module-specific context close to the code by placing `AGENTS.md` files inside subdirectories such as `src/api/` or `src/persistence/`.
- Claude-style `.claude/skills/` is not the Codex convention. Use `.agents/skills/` instead.
- Claude-specific hooks or settings should be replaced with normal project scripts, CI, runbooks, or Codex-native agent files where appropriate.

## Recommended Pattern

Use:

```text
AGENTS.md
.agents/skills/
.codex/agents/
src/<module>/AGENTS.md
docs/decisions/*.md
docs/runbooks/*.md
specs/*
tools/scripts/*
tools/prompts/*
```

Avoid relying on Claude-only file names or discovery behavior.
