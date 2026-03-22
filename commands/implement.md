Implement the following task by making the failing tests pass, using the implementer agent.

Task ID: $ARGUMENTS

---

Use the `implementer` agent. It will:
1. Read .dev/tasks/<task-id>/plan.md and the existing failing tests
2. Follow the plan task-by-task to make tests pass
3. Log any plan deviations to .dev/tasks/<task-id>/deviations.md
4. Run the full test suite to confirm nothing is broken

**After the implementer finishes:** run `/review <task-id>` for spec and code quality review.

> Note: the implementer will stop and ask for approval if it encounters a major plan deviation.
