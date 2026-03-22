---
name: adapting-pipeline
description: Use when setting up the dev pipeline in a new project — audits existing pipeline files and customizes them for the project's stack, test framework, and conventions
---

# Adapting the Pipeline

## Purpose

The user-level pipeline (`~/.claude/`) is generic by design. Each project needs a local `.claude/` layer that tells agents: which test runner to use, which linter to run, which security rules apply, which patterns are standard for this stack.

Running the generic pipeline on a new project without this adaptation step produces poor results.

## Phase 1: Understand the Project

Read before touching anything:
1. Project `CLAUDE.md` (if it exists)
2. `README.md` / `docs/`
3. Package manifest (`package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, etc.)
4. Test configuration files
5. Linter / formatter configuration
6. CI/CD pipeline configuration

Extract:
- Language and version
- Frameworks and key libraries
- Test runner and test conventions (file naming, directory structure)
- Linter/formatter (and how to run it)
- Build command
- Security tools (if any)
- Code style rules

## Phase 2: Inventory the User-Level Pipeline

Classify each file:

| Status | Meaning |
|---|---|
| **Keep** | Works as-is for this project |
| **Extend** | Generic logic is correct; add project-specific rules |
| **Override** | Project-specific version needed in `.claude/` |
| **Skip** | Not relevant to this project's stack |

## Phase 3: Write the Project CLAUDE.md

Use the template at `~/.claude/templates/project-claude.md`. Fill in:
- Stack section: language, framework, test runner, linter, build command
- Conventions section: naming, directory structure, patterns
- Quality gates: coverage threshold, linting rules, security requirements
- Agent customizations: any stack-specific anti-patterns for the implementer

## Phase 4: Create Project-Level Agent Overrides (If Needed)

If the generic agents need stack-specific additions, create `.claude/agents/<name>.md` in the project. This overrides the user-level agent for this project only.

Common overrides:
- `code-reviewer.md` — add framework-specific security rules (e.g., ORM injection patterns, framework-specific auth pitfalls)
- `test-writer.md` — add testing library conventions (e.g., Jest matchers, pytest fixtures)
- `implementer.md` — add required patterns (e.g., "always use repository pattern", "never query in controllers")

## Phase 5: Update settings.json

Add project-level hooks to `.claude/settings.json`:
- PostToolUse linter (run linter on edited files)
- PreToolUse safety gates (block `.env`, secrets, lock files)

Use the template at `~/.claude/templates/project-settings.json`.

## Phase 6: Verify

1. Glob `.claude/` for any broken references to agents or skills
2. Dry-run one complete task through the pipeline (use a trivial feature)
3. Confirm: `/dev`, `/plan`, `/test`, `/implement`, `/review`, `/run-tests` all work

## Checklist

- [ ] Project CLAUDE.md created with all sections filled
- [ ] Test command confirmed working
- [ ] Linter/formatter confirmed working
- [ ] Agent overrides created for stack-specific rules
- [ ] settings.json updated with project hooks
- [ ] Dry-run completed successfully
