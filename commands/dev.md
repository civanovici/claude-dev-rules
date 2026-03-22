Break down the following feature request into discrete tasks using the orchestrator agent.

Feature request: $ARGUMENTS

---

Use the `orchestrator` agent. It will:
1. Read the project CLAUDE.md and relevant codebase context
2. Decompose the request into independently-implementable tasks
3. Write a spec.md for each task in .dev/tasks/<task-id>/
4. Present the full task list for your approval

**After the orchestrator finishes:** review the task list and specs, then run `/plan <task-id>` for each task you want to proceed with.
