---
name: writing-skills
description: Use when creating a new skill file or modifying an existing one — applies TDD to process documentation
---

# Writing Skills

## Core Principle

**NO SKILL WITHOUT A FAILING TEST FIRST.**

A skill that hasn't been tested against real Claude behavior is a hypothesis, not a solution.

## Skills vs Agents

Skills provide process guidance loaded on-demand. They don't execute autonomously — they shape how Claude approaches a task. See `writing-agents` for the distinction.

## Frontmatter Rules

```yaml
---
name: skill-name
description: Use when [triggering conditions only — never workflow summary]
---
```

**Description must:**
- Start with "Use when..."
- Describe triggering conditions, not what the skill does
- Be written in third person
- Be max 1024 characters

**Never put in the description:**
- Summary of the workflow
- What the skill produces
- Implementation details

## Creation Workflow (TDD)

### RED — Baseline
Run the task Claude would use this skill for WITHOUT the skill loaded. Document:
- Which steps does Claude skip?
- Which principles does it violate?
- What does it over-engineer or under-specify?
- What assumptions does it make incorrectly?

This is your failing test.

### GREEN — Write the Skill
Address each documented failure. Structure:

1. **Purpose** — one sentence, what this skill prevents
2. **When to Use** — precise triggering conditions (refine the frontmatter description)
3. **Process** — numbered phases or steps, clear enough to follow mechanically
4. **Rules** — non-negotiable constraints
5. **Never** — explicit anti-patterns observed during baseline testing

### REFACTOR — Close Loopholes
Re-run the baseline tasks with the skill loaded. Find:
- Steps that are still skipped despite guidance
- New problems introduced by the guidance
- Ambiguity in rules that allows rationalization

Fix each loophole with the minimal addition.

## Structure Patterns

Use these for longer skills:
- **Phases** — for sequential processes (Phase 1, Phase 2...)
- **Rules + Anti-patterns** — for principle-based guidance
- **Tables** — for routing decisions or classification
- **Code examples** — only when format matters

## File Location

- User-level (all projects): `~/.claude/skills/<name>/SKILL.md`
- Project-level (this project only): `.claude/skills/<name>/SKILL.md`

## Never

- Write a skill before documenting what problem it solves
- Use vague language in the "Never" section — be specific
- Duplicate guidance that already exists in another skill — cross-reference instead
- Skip the baseline test
