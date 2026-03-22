---
name: writing-agents
description: Use when creating a new agent file or significantly modifying an existing one
---

# Writing Agents

## Agents vs Skills

| | Agents | Skills |
|---|---|---|
| Tool | Task tool (subagent_type) | Skill tool |
| Context | Receives full conversation history | Loaded on-demand, single-response |
| Execution | Autonomous, multiple turns | Guidance only |
| Lives in | `.claude/agents/` or `~/.claude/agents/` | `.claude/skills/*/SKILL.md` |
| Use for | Specialized roles (reviewer, implementer) | Process discipline (TDD, debugging) |

## Frontmatter

```yaml
---
name: agent-name
description: "[Role statement]. Use for [specific task types]. Examples: [2-3 concrete triggers]."
model: inherit  # or: haiku | sonnet | opus
---
```

**Description rules:**
- Third person, no "I"
- Start with role statement, then use cases
- Include 2–3 concrete example triggers (helps Claude Code route correctly)
- Max 1024 characters

**Model selection:**
- `haiku` — quick lookups, simple formatting, low-stakes tasks
- `sonnet` — balanced default (most agents)
- `opus` — deep reasoning, architecture decisions, complex review (use sparingly)
- `inherit` — use parent's model (safe default)

## Creation Workflow

**TDD applied to process documentation:**

### RED — Baseline Without the Agent
Run representative tasks without the agent. Document:
- What mistakes does Claude make without guidance?
- What questions does it ask that it shouldn't need to?
- What context does it lack?

### GREEN — Write the Agent
Address each documented failure with specific guidance. The anatomy of an effective agent:

1. **Persona** — specific role, expertise level, project context
2. **Scope boundaries** — explicit list of what it handles AND what it defers to other agents
3. **Anti-patterns** — specific mistakes it must never make, not generic guidelines
4. **Coordination protocol** — acknowledgment format, reporting format, handoff format
5. **Project context** — relevant commands, file structure, conventions (read from project CLAUDE.md)

### REFACTOR — Test Edge Cases
- Does it correctly defer out-of-scope tasks?
- Does it handle ambiguous inputs?
- Does it escalate blockers rather than guess?

## After Creating or Modifying

Inform the user: **"ACTION REQUIRED: Restart your Claude Code session for the agent to take effect."**

## File Location

- User-level (all projects): `~/.claude/agents/<name>.md`
- Project-level (this project only): `.claude/agents/<name>.md`
- Project overrides user-level when both exist

## Never

- Write agents with overlapping scope (causes routing ambiguity)
- Use generic guidelines in anti-patterns — be specific
- Skip the baseline test (you won't know what to fix)
- Leave the scope boundaries vague
