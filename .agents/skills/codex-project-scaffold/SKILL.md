---
name: codex-project-scaffold
description: Scaffold or retrofit a repository with a Codex-first structure that reduces ambiguity through layered AGENTS.md files, project-local skills, project-local custom agents, commands docs, repo maps, conventions, and reusable prompts. Use when creating a new project template, standardizing a new repository, or upgrading an existing repo so Codex can find context, commands, and ownership boundaries more reliably.
---

# Codex Project Scaffold

## Overview

Create or retrofit a repository into a Codex-first layout with durable instructions, operational docs, native project skills, and reusable custom agents.

Prefer using the scaffold script for the first pass because it creates the base structure consistently and avoids missing folders. After the script runs, tailor the placeholder docs and nested `AGENTS.md` files to the real project.

## Workflow

1. Inspect the repository root and identify whether this is:
   - an empty directory
   - a new repo with little structure
   - an existing repo that needs retrofitting
2. If the user wants the standard layout, run:

   ```bash
   ./scripts/init_codex_project_scaffold.sh [target-directory]
   ```

   Use `.` as the target for the current repository.
3. Review the generated files and keep existing project files intact. Do not overwrite real commands, conventions, or module instructions without checking whether they already exist.
4. Fill in the placeholders that matter most for agent reliability:
   - `docs/commands.md`
   - `docs/repo-map.md`
   - `docs/conventions.md`
   - nested `AGENTS.md` files under real code directories
5. If the repository has recurring workflows, convert them into repo-local skills under `.agents/skills/`.
6. If the repository benefits from repeatable specialized delegation, add custom agent files under `.codex/agents/`.

## What To Generate

The baseline scaffold should include:

- root `AGENTS.md`
- `docs/` with commands, repo map, conventions, decisions, and runbooks
- `specs/` for feature briefs and temporary task context
- `tools/prompts/` and `tools/scripts/`
- `.agents/skills/`
- `.codex/agents/`
- nested `AGENTS.md` files for modules such as `src/api/` and `src/persistence/`

Use the reference tree in `references/template-tree.md` when checking whether the expected structure is present.

## Retrofitting Rules

- Preserve existing README, docs, and code unless the user asked to replace them.
- Merge structure into the repo instead of flattening the repo to fit the template.
- Prefer adding missing files over rewriting established project documentation.
- If a project already has strong conventions, encode them into `AGENTS.md` and docs rather than replacing them with generic placeholders.

## Validation

After scaffolding:

1. Confirm the expected files exist.
2. Ensure `AGENTS.md` explains where commands, conventions, specs, and skills live.
3. Ensure at least one nested `AGENTS.md` exists for a real module when the repo has multiple subsystems.
4. If you create custom agents or skills, keep each focused on one clear job.

## Resources

### scripts/

- `init_codex_project_scaffold.sh`: creates the baseline folder and file structure without overwriting existing files

### references/

- `template-tree.md`: expected tree and file purposes for the scaffold
