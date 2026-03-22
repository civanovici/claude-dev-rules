---
name: writing-plans
description: Use when about to implement any non-trivial feature or change — to create a detailed TDD implementation plan before touching any code
---

# Writing Plans

## Purpose

Create a plan detailed enough that a developer unfamiliar with the codebase could execute it step-by-step. Plans are the contract between intention and implementation — they prevent scope drift and enable meaningful review.

## When to Use

- Before any non-trivial implementation
- After `brainstorming` has produced an approved design
- When invoked by the orchestrator for a specific task

## Required Plan Header

Every plan must include:
- **Feature name** — short slug
- **Goal** — one sentence, what done looks like
- **Architecture approach** — 2–3 sentences, the chosen strategy
- **Tech stack** — relevant frameworks, libraries, test runner
- **Feature branch name** — `feature/<slug>`
- **Task artifacts path** — `.dev/tasks/<task-id>/`

## Task Granularity

Each task should be 2–5 minutes of work. Never larger. Split ruthlessly.

Each task follows this format:
```
### Task N: <name>
- Write test: <exact test description>
- Verify fail: <expected failure message>
- Implement: <exact code change, with file path>
- Verify pass: <expected output>
- Commit: `git commit -m "<type>: <message>"`
```

## Content Requirements

- **Exact file paths** — no "something like `src/`"
- **Complete code samples** for non-trivial logic
- **Precise commands** with expected output
- **DRY/YAGNI/TDD** — don't plan duplication, don't over-engineer, test first

## Routing

- Tasks are mostly independent → route to `subagent-driven-development`
- Tasks are tightly coupled or small → route to `executing-plans`

## On Completion

Save plan to `.dev/tasks/<task-id>/plan.md`.

State: "Plan saved to `.dev/tasks/<task-id>/plan.md`. Ready for review."

**Do not begin implementation until the plan is approved by the user.**
