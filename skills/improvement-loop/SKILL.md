---
name: improvement-loop
description: Use after resolving a bug, failed task, or unexpected agent behavior — to improve the pipeline file that contributed to the problem. Also use when recurring patterns or inefficiencies appear.
---

# The Improvement Loop

## Core Principle

**Fix the issue first. Understand fully. Improve the pipeline last.**

Never edit pipeline files mid-debugging. Premature improvements encode partial understanding and make future bugs harder to trace.

## When to Trigger

**Suggest to user when:**
- An agent produced incorrect output that required manual correction
- A skill was missing guidance that caused a wrong approach
- The same mistake has occurred more than once across sessions
- A hook failed to catch something it should have
- A subagent asked questions the agent definition should have answered
- Review feedback repeatedly flags the same class of issue

**Do NOT trigger:**
- While still debugging the original issue
- For one-off problems unlikely to recur
- For issues outside the pipeline (user error, external service failure, API downtime)
- When the fix is a code change, not a pipeline change

## Mandatory Gate: Is the Issue Resolved?

Before any improvement work, verify ALL of these:
1. The original task is functionally complete
2. All tests pass
3. The user considers the issue resolved

If unsure — ask.

## The Five-Step Cycle

### Step 1: Capture the Problem
Document precisely:
- What went wrong
- Which pipeline file caused or failed to prevent it
- The root cause
- The correct solution
- How it was discovered

### Step 2: Classify the Improvement

| Type | Target | Example |
|---|---|---|
| Anti-pattern | Agent definition | Add "NEVER do X because Y" |
| Missing guidance | Skill content | Add edge case handling |
| New trigger | Skill description | Add symptom to "Use when" |
| Hook gap | settings.json / hook script | Catch file type not handled |
| Script edge case | Orchestration script | Handle unrecognized exit code |
| Missing skill | New skill file | Pattern not yet documented |
| Missing agent | New agent file | Role not yet defined |

### Step 3: Make the Minimal Change

Write the smallest change that prevents the problem from recurring. Do not refactor surrounding content.

### Step 4: Verify the Change

| Change Type | Verification |
|---|---|
| Agent anti-pattern added | Grep for conflicting guidance elsewhere in the file |
| Skill content updated | Read the skill end-to-end for coherence |
| Hook logic added | Run manually with a test input |
| New skill | Invoke `writing-skills` |
| New agent | Invoke `writing-agents` |

### Step 5: Commit

```
git add .claude/<changed-file>
git commit -m "improve: <file> — <what was added and why>"
```

## Routing

| What Needs Changing | How to Change It |
|---|---|
| Existing skill (small edit) | Edit directly |
| Existing agent (small edit) | Edit directly |
| New skill | Invoke `writing-skills` |
| New agent | Invoke `writing-agents` |
| Hook script | Dispatch `bash-script-craftsman` if available, else write manually |
| settings.json | Edit directly |

## Never

- Improve while the original issue is unresolved
- Make changes without asking the user first
- Improve after a single occurrence — one instance rarely justifies a pipeline change
- Rewrite instead of appending (preserve history)
- Skip the verification step
