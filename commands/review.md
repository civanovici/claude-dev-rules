Review the implementation for the following task — spec conformance first, then code quality.

Task ID: $ARGUMENTS

---

**Stage 1 — Spec Review** (spec-reviewer agent):
Use the `spec-reviewer` agent. It will check:
- Did the implementation achieve the goals in spec.md?
- Does it follow the plan's intent?
- Is there any scope creep?

If spec review passes → proceed to Stage 2.
If spec review fails → run `/implement <task-id>` to fix the issues, then re-run this command.

---

**Stage 2 — Code Quality Review** (code-reviewer agent):
Use the `code-reviewer` agent. It will check:
- Security (OWASP Top 10)
- SOLID principles
- Design patterns (misuse/overuse)
- Code complexity and cognitive load
- Code smells and readability
- Error handling
- Refactoring suggestions

Results are categorized: **Critical** (must fix), **Important** (should fix), **Suggestion** (optional).

**After review:** address Critical and Important findings, then run `/run-tests <task-id>` to verify everything passes.
