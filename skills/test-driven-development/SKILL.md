---
name: test-driven-development
description: Use when writing any production code — enforces RED-GREEN-REFACTOR discipline with mandatory coverage of corner cases, invalid inputs, and error states
---

# Test-Driven Development

## Iron Law

**NO PRODUCTION CODE WITHOUT A FAILING TEST FIRST.**

This is not a suggestion. It is not negotiable. There are no exceptions.

## RED → GREEN → REFACTOR Cycle

### RED — Write One Minimal Failing Test

Write the smallest test that meaningfully captures ONE behavior. Run it. Confirm it fails.

**What to confirm:**
- It fails for the right reason (not a syntax error, import error, or wrong assertion)
- The failure message is informative
- No other tests break because of it

Never write multiple failing tests at once.

### GREEN — Write the Simplest Code That Passes

Write only enough production code to make that test pass. No more.

**Rules:**
- Resist the urge to generalize before the test demands it
- If the simplest solution is ugly — good. Refactoring comes next.
- Verify: that test passes AND all previous tests still pass

### REFACTOR — Clean Up While Staying Green

Now improve the code — structure, naming, duplication. Run tests after every change.

**Rules:**
- No new behavior during refactor
- No new tests during refactor (unless you find a gap — stop, write the test, go through RED first)
- Tests stay green throughout

**Repeat from RED.**

## Test Coverage Requirements

Every behavior must be tested. "Behavior" includes:

### Happy Path
- The normal, expected input producing the expected output

### Corner Cases (Mandatory)
- Empty collections, zero values, single-element collections
- Minimum and maximum boundary values (on and off the boundary)
- Collections at capacity limits
- Null/nil/undefined where the type allows it

### Invalid Inputs (Mandatory)
- Wrong types (where applicable)
- Out-of-range values
- Malformed strings/data
- Missing required fields

### Error States (Mandatory)
- Expected exceptions — verify type AND message
- Cascading failures (what happens when a dependency fails)
- Partial failure modes

### Concurrency / State (When Applicable)
- Race conditions on shared state
- Idempotency (calling twice produces the same result)
- Order-dependency (does call order matter?)

## Rules for Test Quality

- **Real behavior, not implementation** — test what the code does, not how it does it
- **Minimal mocks** — mock only external I/O (network, disk, time); never mock the code under test
- **One assertion per test** (where practical) — multiple assertions obscure which behavior failed
- **Descriptive names** — `test_returns_error_when_email_missing` not `test_validation_2`
- **No test that can never fail** — if you can't imagine it failing, it's not testing anything

## If Code Was Written Before Tests

Delete it. Start over with a failing test. Do not keep it "as reference." It will contaminate your test design.

> "Tests written after the fact pass immediately, proving nothing about behavior discovery."

## If Three Consecutive Tests Pass Without Refactoring

Stop. Refactor now. Letting technical debt accumulate during RED-GREEN makes REFACTOR impossible.
