# claude-dev-rules

A portable Claude Code dev pipeline with hard gates between every stage of development.

## What this is

A set of skills, agents, and slash commands that enforce a structured workflow:

```
/dev "feature"  →  /plan <id>  →  /test <id>  →  /implement <id>  →  /review <id>  →  /run-tests <id>
```

Each stage writes a file artifact and stops. The next stage only starts when you explicitly invoke it. No chaining, no autonomy past the gate.

## Install

```bash
git clone git@github.com:civanovici/claude-dev-rules.git
cd claude-dev-rules
bash install.sh
```

Then restart your Claude Code session.

## Set up a project

```bash
cp ~/.claude/templates/project-claude.md <your-project>/CLAUDE.md
# fill in the stack, test command, conventions
```

## Usage

```bash
/dev "add OAuth login"          # break into tasks, write specs
/plan oauth-login-01            # explore codebase, write implementation plan
/test oauth-login-01            # write failing tests (TDD, RED state)
/implement oauth-login-01       # make tests pass
/review oauth-login-01          # spec check + security/design/quality review
/run-tests oauth-login-01       # run suite, analyze failures, propose fixes
```

## Pipeline stages

| Stage | Agent | Gate output | Stops until |
|---|---|---|---|
| `/dev` | orchestrator | Task list + spec.md per task | You approve scope |
| `/plan` | planner | plan.md with TDD steps | You approve plan |
| `/test` | test-writer | Failing tests (RED) | You approve coverage |
| `/implement` | implementer | Green tests, diff | You approve diff |
| `/review` | spec-reviewer + code-reviewer | Spec + quality findings | You approve or request changes |
| `/run-tests` | test-runner | Pass/fail + fix proposals | You approve each fix |

## What's included

```
skills/              # process discipline (TDD, debugging, planning, improvement loop)
agents/              # specialized roles per stage
commands/            # slash commands (/dev, /plan, /test, /implement, /review, /run-tests)
hooks/               # session-start: injects skill awareness into every session
templates/           # project-claude.md: fill in per project
settings.json        # hooks config + safety gates (blocks .env, secrets, lock files)
```

## Portability

- All files install to `~/.claude/` — active in every project on the machine
- Project-specific overrides go in `.claude/` at the project root (stack rules, test framework, security policies)
- The `adapting-pipeline` skill guides customization for a new project

## Update

```bash
cd claude-dev-rules
git pull
bash install.sh
```
