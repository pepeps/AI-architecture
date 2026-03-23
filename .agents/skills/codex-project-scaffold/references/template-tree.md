# Codex Project Scaffold Tree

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
│   │   ├── code-review.md
│   │   ├── feature-brief.md
│   │   └── refactor.md
│   └── scripts/
└── src/
    ├── api/
    │   └── AGENTS.md
    └── persistence/
        └── AGENTS.md
```

## File Roles

- `AGENTS.md`: repository-wide instructions and definition of done
- `.agents/skills/`: project-local reusable workflows Codex can discover
- `.codex/agents/`: project-local subagent definitions
- `docs/commands.md`: exact commands so agents do not guess
- `docs/repo-map.md`: ownership boundaries and module map
- `docs/conventions.md`: project-specific coding rules
- `specs/`: task-specific planning documents
- nested `AGENTS.md`: module-local instructions
