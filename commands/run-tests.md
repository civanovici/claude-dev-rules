Run the full test suite and analyze any failures for the following task using the test-runner agent.

Task ID: $ARGUMENTS

---

Use the `test-runner` agent. It will:
1. Run the full test suite (command from project CLAUDE.md)
2. Triage failures: regressions, new failures, flaky tests
3. Perform root cause analysis on each failure
4. Propose specific fixes with code sketches
5. **Wait for your approval before applying any fix**

**On approval:** the test-runner applies only the fixes you approved, then re-runs the suite to verify.

> The test-runner never modifies tests to make them pass. If a test has a genuine bug, that requires separate approval.
