Create a detailed TDD implementation plan for the following task using the planner agent.

Task ID: $ARGUMENTS

---

Use the `planner` agent. It will:
1. Read .dev/tasks/<task-id>/spec.md
2. Explore the codebase for relevant patterns and existing code
3. Write a step-by-step TDD plan to .dev/tasks/<task-id>/plan.md
4. Present the plan for your approval

**After the planner finishes:** review plan.md, then run `/test <task-id>` to write the tests before implementation.
