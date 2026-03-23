# Codex Project Template

This repository is a Codex-first project template for future workspaces.

It is designed to give Codex:

- layered instructions through `AGENTS.md`
- project-local reusable skills through `.agents/skills/`
- reusable custom subagents through `.codex/agents/`
- stable source-of-truth docs for commands, ownership, and conventions

## Structure

```text
.
├── .agents/
│   └── skills/
├── .codex/
│   ├── agents/
│   └── config.toml
├── AGENTS.md
├── README.md
├── docs/
│   ├── architecture.md
│   ├── codex-map.md
│   ├── commands.md
│   ├── conventions.md
│   ├── repo-map.md
│   ├── decisions/
│   │   ├── README.md
│   │   └── _template.md
│   └── runbooks/
│       ├── README.md
│       └── _template.md
├── specs/
│   ├── README.md
│   └── feature-template.md
├── tools/
│   ├── prompts/
│   │   ├── README.md
│   │   ├── code-review.md
│   │   ├── feature-brief.md
│   │   └── refactor.md
│   └── scripts/
│       └── README.md
└── src/
    ├── api/
    │   └── AGENTS.md
    └── persistence/
        └── AGENTS.md
```

## How To Use This Template

1. Put repository-wide rules in `AGENTS.md`.
2. Add nested `AGENTS.md` files near specialized code.
3. Document exact build and verification commands in `docs/commands.md`.
4. Keep architectural decisions and runbooks in `docs/`.
5. Store reusable project skills in `.agents/skills/`.
6. Store custom subagent definitions in `.codex/agents/`.
7. Keep one-off task context in `specs/` instead of bloating long-lived docs.

## Why This Reduces Hallucinations

- Codex can discover instructions close to the code it is changing.
- Commands and ownership are explicit instead of inferred.
- Project-local skills can encode repeatable workflows.
- Custom agents let you split exploration, review, and documentation work into repeatable roles.

See `docs/codex-map.md` for the Claude-to-Codex translation and `docs/repo-map.md` for the intended ownership model.
