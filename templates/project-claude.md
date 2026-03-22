# CLAUDE.md — Project Context

> Copy this file to your project root as `CLAUDE.md` and fill in every section.
> The dev pipeline reads this file to understand your stack and conventions.
> Delete these instruction comments when done.

---

## Stack

| Setting | Value |
|---|---|
| Language | <!-- e.g. TypeScript 5.4, Python 3.12, Go 1.22 --> |
| Framework | <!-- e.g. Next.js 14, FastAPI, Gin --> |
| Runtime | <!-- e.g. Node 20, Python 3.12 --> |
| Package manager | <!-- e.g. pnpm, poetry, go mod --> |

## Commands

```bash
# Install dependencies
# e.g. pnpm install

# Run tests (full suite)
# e.g. pnpm test
# e.g. pytest
# e.g. go test ./...

# Run tests (single file or pattern)
# e.g. pnpm test -- --testPathPattern=auth
# e.g. pytest tests/test_auth.py

# Lint / format
# e.g. pnpm lint
# e.g. ruff check . && ruff format .

# Build
# e.g. pnpm build

# Start dev server
# e.g. pnpm dev
```

## Project Structure

```
<!-- Describe the key directories and what lives in each -->
src/
  <!-- e.g. -->
  domain/       # business logic, no framework dependencies
  application/  # use cases, orchestration
  infrastructure/ # DB, HTTP, external services
  api/          # route handlers / controllers
tests/
  unit/
  integration/
```

## Architecture Decisions

<!-- List key architectural decisions agents must respect -->
<!-- Examples: -->
- <!-- Always use repository pattern for data access -->
- <!-- Never query the database from controllers -->
- <!-- Use Result type for error handling, never throw in domain layer -->
- <!-- All external HTTP calls go through the HttpClient abstraction -->

## Testing Conventions

| Setting | Value |
|---|---|
| Test framework | <!-- e.g. Jest, pytest, testing package --> |
| Assertion library | <!-- e.g. built-in, chai, assertpy --> |
| Test file naming | <!-- e.g. *.test.ts, test_*.py, *_test.go --> |
| Test location | <!-- e.g. co-located with source, tests/ directory --> |
| Mock library | <!-- e.g. jest.mock, unittest.mock, testify/mock --> |
| Coverage threshold | <!-- e.g. 80% --> |

## Code Style

| Setting | Value |
|---|---|
| Formatter | <!-- e.g. prettier, black, gofmt --> |
| Linter | <!-- e.g. eslint, ruff, golangci-lint --> |
| Max line length | <!-- e.g. 100 --> |
| Naming convention | <!-- e.g. camelCase functions, PascalCase classes --> |

## Security Requirements

<!-- Stack-specific security rules the reviewer must enforce -->
<!-- Examples: -->
- <!-- Always use parameterized queries — never string-interpolate SQL -->
- <!-- JWT tokens must be validated with the shared AuthMiddleware -->
- <!-- User-supplied filenames must be sanitized before disk operations -->
- <!-- All API endpoints require authentication unless explicitly marked public -->

## Patterns to Follow

<!-- Patterns that are established in this codebase — implementer must match these -->
<!-- Examples: -->
- <!-- New HTTP handlers extend BaseHandler in src/api/base.ts -->
- <!-- Database models use ActiveRecord pattern from models/base.py -->
- <!-- Service classes are stateless — no instance variables -->

## Patterns to Avoid

<!-- Anti-patterns specific to this stack or codebase -->
<!-- Examples: -->
- <!-- Never use raw SQL strings — always use the query builder -->
- <!-- Never import from sibling layers (domain must not import infrastructure) -->
- <!-- Never use any type in TypeScript without a comment explaining why -->

## Task Artifacts Location

```
.dev/tasks/<task-id>/
  spec.md          # written by orchestrator
  plan.md          # written by planner
  deviations.md    # written by implementer (if any deviations)
  review.md        # written by code-reviewer
  test-results.md  # written by test-runner
```
