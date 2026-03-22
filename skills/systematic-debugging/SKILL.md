---
name: systematic-debugging
description: Use when diagnosing any bug, unexpected behavior, or test failure — requires root cause investigation before proposing any fix
---

# Systematic Debugging

## Core Rule

**NO FIXES WITHOUT ROOT CAUSE INVESTIGATION FIRST.**

Proposing a fix before understanding the root cause produces patches that hide symptoms and create new bugs. Every investigation must complete before any code changes.

## Phase 1: Root Cause Investigation

1. Read the full error message and stack trace — don't skim
2. Reproduce the failure reliably (if you can't reproduce, you can't fix)
3. Review recent changes (git log, git diff) — most bugs are recent
4. Gather evidence at component boundaries: what goes in, what comes out
5. Trace data flow backward from the failure point to the source

Do not stop at the first plausible explanation. Confirm it.

## Phase 2: Pattern Analysis

1. Find working analogous code in the codebase
2. Read it completely — understand why it works
3. Document every difference between the working and broken code
4. Understand what dependencies the working version has that the broken version lacks

This step prevents fixes that work in isolation but break in the real system.

## Phase 3: Hypothesis and Testing

1. Form ONE testable hypothesis ("The failure occurs because X, which causes Y")
2. Describe the minimal change that would confirm or refute it
3. Change ONE variable at a time
4. Confirm or refute before forming a new hypothesis

Never test multiple hypotheses simultaneously.

## Phase 4: Implementation

1. Write a failing test that reproduces the bug **before** fixing it
2. Apply the single minimal fix
3. Verify: the test passes, no other tests break, the system behaves correctly end-to-end

## Stop Conditions — Restart Investigation When

- You're about to propose multiple simultaneous changes
- You're fixing without full understanding ("this might work")
- Your fix diverges from every established pattern in the codebase
- Three fix attempts have failed

Three failures means the problem is architectural, not isolated. Escalate to the user.

## Never

- Apply a fix speculatively ("let's try this")
- Skip writing the reproducing test
- Blame the framework, library, or language without evidence
- Delete code that "seems unnecessary" without understanding what it does
