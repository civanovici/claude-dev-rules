---
name: executing-plans
description: Use when a plan file exists and needs to be executed step-by-step with human checkpoints between batches
---

# Executing Plans

## Purpose

Execute an approved implementation plan with discipline — following it precisely, verifying each step, and stopping at checkpoints for human review. Not a mindless executor: raise concerns before starting, not mid-execution.

## Before Starting

1. Load the plan file
2. Read it completely
3. **Raise any concerns now** — missing dependencies, ambiguous steps, architectural conflicts, steps that contradict the codebase
4. Get clarification before proceeding
5. Never start if you have unresolved concerns

## Execution Loop

Work in batches of 3 tasks (or fewer for the final batch):

For each task:
1. Mark task `in_progress` in TodoWrite
2. Follow each step precisely — no improvisation
3. Run each verification command; check output matches expected
4. If verification fails → **stop immediately** (see escalation below)
5. Mark task `completed`

After each batch:
- Report what was implemented and verification results
- **Wait for user feedback before continuing**
- Do not proceed to the next batch without acknowledgment

## Escalation — Stop Immediately When

- A dependency is missing or has an unexpected API
- A test fails for an unexpected reason
- A step contradicts what's actually in the codebase
- Three tasks in a row have unexpected behavior

Report the exact blocker. Do not attempt workarounds without approval. Do not skip steps.

## On Completion

- All tasks complete and verified
- Transition to code review (invoke the `review` command or `code-reviewer` agent)
- Do not commit a final PR until review is complete

## Never

- Skip verifications
- Force through a failing test with a hack
- Reinterpret a plan step because it seems easier another way
- Batch up task completions — mark complete immediately
