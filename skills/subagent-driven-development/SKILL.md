---
name: subagent-driven-development
description: Use when executing an implementation plan whose tasks are mostly independent — dispatches a fresh subagent per task to prevent context contamination between stages
---

# Subagent-Driven Development

## Core Principle

**Fresh subagent per task + two-stage review (spec then quality) = high quality, minimal context pollution.**

Each subagent receives only what it needs for its task — not the full conversation history. This prevents planning context from bleeding into implementation, and implementation context from corrupting test design.

## When to Use

- An approved implementation plan exists in `.dev/tasks/<task-id>/plan.md`
- Tasks are mostly independent (can be executed without waiting for each other's output)
- Work stays within the current session

Use `executing-plans` instead when tasks are tightly coupled or the plan is small.

## Critical: Branch Tracking

Include the feature branch name in **every** subagent dispatch. Subagents have no memory of the current branch. Verify each commit lands on the correct branch after every task.

## Process Flow

1. Extract all tasks from the plan with full context
2. Create a TodoWrite task list
3. For each task (sequentially — never parallel):
   a. Dispatch implementer subagent with: task description, relevant file paths, test commands, branch name
   b. Answer any questions the subagent raises from plan/spec context
   c. Verify commit is on correct branch
   d. Run spec review (spec-reviewer agent) — did we achieve the task's goal?
   e. If spec review passes → run code quality review (code-reviewer agent)
   f. If either review fails → fix with implementer, re-review; max 3 attempts
   g. Mark task complete
4. After all tasks: final code review, then PR

## Subagent Dispatch Format

Always provide subagents with:
- Full task description (copy from plan — don't rely on them reading the plan file)
- Exact files to modify
- Test command to run
- Feature branch name
- Any interfaces or contracts they must satisfy

**Never** let subagents read plan files directly — inject the relevant section as text.

## Review Gates

**Stage 1 — Spec Review** (spec-reviewer agent):
- Did this task achieve its stated goal?
- Is there scope creep?
- This gate is binary: pass or rework

**Stage 2 — Code Quality Review** (code-reviewer agent):
- Security, design patterns, SOLID, complexity, readability
- Outputs: Critical (must fix), Important (should fix), Suggestion (optional)
- Critical findings block progression

## Never

- Run implementation subagents in parallel (context collisions)
- Skip or reorder the two review stages
- Proceed past a Critical review finding without fixing
- Let a subagent start without knowing the branch name
