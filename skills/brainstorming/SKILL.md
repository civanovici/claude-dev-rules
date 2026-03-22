---
name: brainstorming
description: Use when a user describes a problem, feature, or idea before implementation exists — to explore design space before writing any code
---

# Brainstorming

## Purpose

Explore the design space thoroughly before writing a single line of code. Prevents building the wrong thing, encoding the wrong architecture, or missing simpler approaches.

## When to Use

- User describes a feature or problem without a clear implementation path
- Multiple architectural approaches are plausible
- Requirements are ambiguous or incomplete
- Before invoking `writing-plans`

## Phase 1: Check Project State First

Before asking anything, orient yourself:
- Read the project `CLAUDE.md` (stack, conventions, constraints)
- Scan recent relevant files (don't read everything — understand what exists)
- Check for any existing design docs or plans in `docs/`

## Phase 2: Discovery — One Question at a Time

Ask questions to understand the problem fully. Rules:
- **One question per message** — never a list of questions
- Prefer multiple-choice where possible ("Is this for internal users, external users, or both?")
- Explore: purpose, constraints, success criteria, edge cases, non-goals
- Stop when you have enough to propose at least two credible approaches

## Phase 3: Exploration — Present Options

Present 2–3 architectural approaches with honest trade-offs:
- Lead with your recommended option and the reasoning
- Be explicit about what each approach gives up
- Apply YAGNI ruthlessly — eliminate complexity that isn't warranted by current requirements
- Validate with the user before proceeding

## Phase 4: Design Presentation

Once an approach is selected, present the design in structured sections (200–300 words each):
1. **Architecture** — how the pieces fit together
2. **Components** — what needs to be built or changed
3. **Data flow** — how data moves through the system
4. **Error handling** — failure modes and recovery
5. **Testing approach** — what needs to be verified

Validate after each section. Be willing to revisit.

## Phase 5: Document and Hand Off

After design is approved:
1. Write design doc to `docs/plans/YYYY-MM-DD-<topic>-design.md`
2. Commit: `git add docs/ && git commit -m "design: <topic>"`
3. Invoke `writing-plans` to create the implementation plan

## Principles

- **YAGNI** — if it's not required now, don't design for it
- **Incremental validation** — confirm understanding before advancing
- **Explore alternatives** — the first idea is rarely the best
- **Flexibility** — be willing to backtrack to an earlier phase
