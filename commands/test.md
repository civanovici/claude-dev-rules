Write failing tests (RED state) for the following task using the test-writer agent.

Task ID: $ARGUMENTS

---

Use the `test-writer` agent. It will:
1. Read .dev/tasks/<task-id>/spec.md and plan.md (interface contracts only)
2. Write tests covering happy path, corner cases, invalid inputs, and error states
3. Run the tests to confirm they fail (RED state)
4. Present the test coverage for your approval

**After the test-writer finishes:** review the tests, then run `/implement <task-id>` to make them pass.

> TDD note: tests are written BEFORE implementation. The test-writer does not read production code for the feature being built.
