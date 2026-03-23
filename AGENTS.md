# Repository Instructions

This repository is a reusable Codex-first project template.

## Primary Rule

Reduce ambiguity before making changes. Prefer documented commands, explicit ownership, and local instructions over inference.

## Read First

Before changing the repository, check these files when they exist:

- `docs/commands.md` for install, dev, test, lint, and build commands
- `docs/repo-map.md` for ownership and change boundaries
- `docs/conventions.md` for project-specific rules
- `specs/` for task-specific context
- the nearest nested `AGENTS.md` under `src/`

## File Roles

- `AGENTS.md`: repository-wide instructions
- nested `AGENTS.md`: module-specific rules
- `.agents/skills/`: reusable project-local skills
- `.codex/agents/`: reusable custom subagent definitions
- `docs/`: long-lived project knowledge
- `specs/`: temporary or task-specific implementation context
- `tools/scripts/`: helper scripts
- `tools/prompts/`: reusable prompt templates and checklists

## Working Rules

- Prefer the smallest defensible change.
- If behavior changes, update the relevant docs or spec in the same task.
- If architecture changes, add or update a decision record in `docs/decisions/`.
- If an operation is repeatable, document it in `docs/runbooks/` or promote it into a skill.
- Do not create `CLAUDE.md`; use `AGENTS.md`.
- Do not rely on memory for repository commands when `docs/commands.md` should define them.

## Definition Of Done

A task is not complete until the following are true when applicable:

- code changes are implemented
- the relevant verification command was run
- affected instructions or docs are updated
- any new repeated workflow has a durable home in docs, prompts, scripts, or skills
