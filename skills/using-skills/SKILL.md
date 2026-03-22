---
name: using-skills
description: Use when starting any task to check whether a skill applies before acting
---

# Using Skills

## Core Rule

**Invoke applicable skills BEFORE taking any action.** Even at 1% applicability, check first. This is non-negotiable.

## When to Invoke

Immediately after receiving a user message — before reading files, writing code, or running commands.

## How to Decide

1. Read the task
2. Scan the available skills list
3. If any skill matches even partially → invoke it
4. Only proceed without a skill if none applies

## Priority Order

1. **Process skills first** — they define HOW to work (brainstorming, systematic-debugging establish the method)
2. **Implementation skills second** — they guide execution within that method

## Skill Types

- **Rigid skills** — follow exactly, no deviation (test-driven-development, systematic-debugging)
- **Flexible skills** — adapt the principles to context (brainstorming, writing-plans)

## Red Flag Rationalizations (Never Accept These)

- "This is just a simple question" → still check
- "I need more context first" → skills provide context
- "I can read a file quickly before checking" → skills first
- "The user seems to want this done fast" → skills still apply

## Skill Inventory Quick Reference

| Skill | Invoke When |
|---|---|
| `brainstorming` | User describes a problem or feature before implementation exists |
| `writing-plans` | About to implement anything non-trivial |
| `executing-plans` | A plan file exists and needs to be executed |
| `test-driven-development` | Writing any production code |
| `systematic-debugging` | Diagnosing a bug or unexpected behavior |
| `subagent-driven-development` | Executing a plan with mostly independent tasks |
| `improvement-loop` | A pipeline file produced bad output or recurring mistakes appear |
| `writing-agents` | Creating or modifying an agent file |
| `writing-skills` | Creating or modifying a skill file |
| `adapting-pipeline` | Setting up the pipeline in a new project |
