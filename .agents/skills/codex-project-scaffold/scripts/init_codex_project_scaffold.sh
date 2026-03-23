#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-.}"

mkdir -p "$TARGET_DIR"

write_if_missing() {
  local path="$1"

  if [ -e "$path" ]; then
    echo "skip  $path"
    return 0
  fi

  mkdir -p "$(dirname "$path")"
  cat > "$path"
  echo "create $path"
}

write_if_missing "$TARGET_DIR/README.md" <<'EOF'
# Codex Project Template

This repository uses a Codex-first layout.
EOF

write_if_missing "$TARGET_DIR/AGENTS.md" <<'EOF'
# Repository Instructions

Reduce ambiguity before making changes.

- Check `docs/commands.md` for exact commands.
- Check `docs/repo-map.md` for ownership.
- Check `docs/conventions.md` for project-specific rules.
- Check `specs/` for task-specific context.
- Check the nearest nested `AGENTS.md` before changing code in a module.
EOF

write_if_missing "$TARGET_DIR/docs/architecture.md" <<'EOF'
# Architecture

Document the high-level system design here.
EOF

write_if_missing "$TARGET_DIR/docs/commands.md" <<'EOF'
# Commands

Record exact commands here for install, dev, test, lint, build, and release.
EOF

write_if_missing "$TARGET_DIR/docs/conventions.md" <<'EOF'
# Conventions

Capture project-specific coding and workflow rules here.
EOF

write_if_missing "$TARGET_DIR/docs/repo-map.md" <<'EOF'
# Repository Map

Describe ownership boundaries and directory responsibilities here.
EOF

write_if_missing "$TARGET_DIR/docs/decisions/README.md" <<'EOF'
# Decisions

Store architecture decision records in this directory.
EOF

write_if_missing "$TARGET_DIR/docs/decisions/_template.md" <<'EOF'
# ADR Title

- Status: proposed
- Date: YYYY-MM-DD
EOF

write_if_missing "$TARGET_DIR/docs/runbooks/README.md" <<'EOF'
# Runbooks

Store repeatable operational procedures in this directory.
EOF

write_if_missing "$TARGET_DIR/docs/runbooks/_template.md" <<'EOF'
# Runbook Title

## Purpose
EOF

write_if_missing "$TARGET_DIR/specs/README.md" <<'EOF'
# Specs

Use this directory for feature briefs, migration plans, and technical investigations.
EOF

write_if_missing "$TARGET_DIR/specs/feature-template.md" <<'EOF'
# Feature Brief

## Goal
EOF

write_if_missing "$TARGET_DIR/tools/prompts/code-review.md" <<'EOF'
# Code Review Prompt

Review for correctness, regressions, security risks, and missing tests.
EOF

write_if_missing "$TARGET_DIR/tools/prompts/refactor.md" <<'EOF'
# Refactor Prompt

Refactor with the smallest defensible surface area and preserve behavior.
EOF

write_if_missing "$TARGET_DIR/tools/prompts/feature-brief.md" <<'EOF'
# Feature Brief Prompt

Create a compact implementation brief before coding.
EOF

write_if_missing "$TARGET_DIR/tools/scripts/README.md" <<'EOF'
# Scripts

Place project-specific helper scripts here.
EOF

write_if_missing "$TARGET_DIR/.agents/skills/README.md" <<'EOF'
# Project Skills

Store project-local reusable skills here.
EOF

write_if_missing "$TARGET_DIR/.codex/config.toml" <<'EOF'
[agents]
max_threads = 6
max_depth = 1
EOF

write_if_missing "$TARGET_DIR/.codex/agents/pr-explorer.toml" <<'EOF'
name = "pr_explorer"
description = "Read-only codebase explorer for gathering evidence before changes are proposed."
developer_instructions = """
Stay in exploration mode.
Trace the real execution path and cite files and symbols.
"""
EOF

write_if_missing "$TARGET_DIR/.codex/agents/reviewer.toml" <<'EOF'
name = "reviewer"
description = "PR reviewer focused on correctness, security, and missing tests."
developer_instructions = """
Review code like an owner.
Prioritize correctness, security, behavior regressions, and missing test coverage.
"""
EOF

write_if_missing "$TARGET_DIR/src/api/AGENTS.md" <<'EOF'
# API Module Instructions

Document API-specific contracts, validation rules, and test expectations here.
EOF

write_if_missing "$TARGET_DIR/src/persistence/AGENTS.md" <<'EOF'
# Persistence Module Instructions

Document schema, migration, and transaction rules here.
EOF
